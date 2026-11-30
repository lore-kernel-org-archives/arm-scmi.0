Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050190;
	b=DlpUYNCmU+gjsJ+AwiB0UH6RJN5SzKeZ6dux2NxG/WGvfjLf1WqHlUlbaO9rJfFde+b7
	 krmfuZ0LnVLh/LISBcQvnTNu4Pep7asZQ2Q4DtV4/ZNsxQ1qguE9uxTXuq+i1WHiA8/my
	 WIKqaqMhYk0Kx9lVu2o1pNfgKFRGnZTvV1Ph2rrPDw00CrNxHRgQlQGAlE+Jmp8DreUyB
	 xYjNkT3H9d57M+DqvgPT6gI2DaRxMKL6vvZgXzdrdB/CmUVifz8Zxu1tbaMdJYGV2OqhL
	 SMDrbbsbR00zadFl/rRiL3mP/DRdF5/HeFipr7G/yJ4sgrqEx3ndn8tRC8j8MC2iuDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050190;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sTnmjg/VDDJgToCzZdwnZqFMipmS7h7V5GQNSdDDCVY=;
	b=BoXBLLUibfkJPTN4F5UXxlPS3WJZxp19GtF/8gxLQKNBSxSl7zofTb6c7qWiZiKbahP/
	 MwaDaneAQnJw1f63PKnAm4JrVGiD5h4gnFUIdWjIMYHUPt1skxTKez/B42QZR8lr9MTTg
	 F1m/zUqsaC4SFX6Fu/0J5kNJ7vkZsrxmHOWzJOaH6vD43faVHy9qEtJg6FIL7hPjFfYIG
	 34n3HQhk50Ro2uQivmAqsm9chVbJ/+Bls6bJzH7pl2/xYImbVekl0V8E/3nuF+YGMN68H
	 2oEtqGi5KqFsa9Kq26seRL5/Prm9pK91NwlKKym1Z05M00VLTAw05YUYoAf5sm9yLVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eA1sEwe4;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4A1A606A686;
	Mon, 30 Nov 2026 14:49:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A1A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eA1sEwe4
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 717451595;
	Mon, 30 Nov 2026 06:49:45 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5DB643F7D8;
	Mon, 30 Nov 2026 06:49:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796050188; bh=oOTh7Tg7PyTyrsOHfuW5eYxqQS95t1pI4XQPQPnaA9M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=eA1sEwe4PKMj6eKtKol44rh6b/s9LRtxSKvxC5hXqmF4ti9S6OumztJ+B/OieBNwX
	 s0CX3Vhkr+whIZrWYkTpwGiD885ftUqi5Za6l8MT+c8DYFf2GMpAegw+EhPmTPyDcc
	 2jxB737+7apVXE1aXTtdtNtk/tC3RPOw22slCh6I=
From: Cristian Marussi <cristian.marussi@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@kernel.org,
	philip.radford@arm.com,
	lui2012qwq@gmail.com,
	Cristian Marussi <cristian.marussi@arm.com>
Subject: [PATCH v3 1/3] firmware: arm_scmi: Avoid deadlocks between reboot notifier and forceful work
Date: Mon, 30 Nov 2026 14:49:22 +0000
Message-ID: <20261130144924.343166-2-cristian.marussi@arm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130144924.343166-1-cristian.marussi@arm.com>
References: <20261130144924.343166-1-cristian.marussi@arm.com>
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When an ongoing reboot is detected scmi_reboot_notifier() cancels the
scheduled pending delayed work by calling cancel_delayed_work_sync():
this is done while holding sc->state_mtx which is also taken by the
worker is trying to synchronously cancel.

Such locking, though, guarantees mutual exclusion between the conflicting
activities carried on by the two threads, but it is in turn leading to an
ABBA deadlock with the internal reboot notifier locking.

Stop synchronously waiting for the cancellation so as to avoid deadlock
and temporarily drop state_mtx while unregistering the reboot notfier.

Fixes: 2c4b97fee94a ("firmware: arm_scmi: Add SCMI System Power Control driver")
Reported-by: Chengyu Liu <lui2012qwq@gmail.com>
Signed-off-by: Cristian Marussi <cristian.marussi@arm.com>
---
v2 --> v3
 - drop mutex before unregistering reboot notifier
 - use dev_warn() to log forceful transititon
---
 .../firmware/arm/scmi/scmi_power_control.c    | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/arm/scmi/scmi_power_control.c b/drivers/firmware/arm/scmi/scmi_power_control.c
index e791a206768c..0be9ca01e3fe 100644
--- a/drivers/firmware/arm/scmi/scmi_power_control.c
+++ b/drivers/firmware/arm/scmi/scmi_power_control.c
@@ -140,7 +140,7 @@ static int scmi_reboot_notifier(struct notifier_block *nb,
 
 	if (sc->state == SCMI_SYSPOWER_REBOOTING) {
 		dev_dbg(sc->dev, "Reboot in progress...cancel delayed work.\n");
-		cancel_delayed_work_sync(&sc->forceful_work);
+		cancel_delayed_work(&sc->forceful_work);
 	}
 	mutex_unlock(&sc->state_mtx);
 
@@ -188,12 +188,22 @@ static void scmi_forceful_work_func(struct work_struct *work)
 	dwork = to_delayed_work(work);
 	sc = dwork_to_sconf(dwork);
 
-	dev_dbg(sc->dev, "Graceful request timed out...forcing !\n");
 	mutex_lock(&sc->state_mtx);
-	/* avoid deadlock by unregistering reboot notifier first */
-	unregister_reboot_notifier(&sc->reboot_nb);
-	if (sc->state == SCMI_SYSPOWER_IN_PROGRESS)
-		scmi_request_forceful_transition(sc);
+	if (sc->state == SCMI_SYSPOWER_IN_PROGRESS) {
+		mutex_unlock(&sc->state_mtx);
+		/*
+		 * Avoid deadlock by unregistering reboot notifier first
+		 * while NOT holding state_mtx.
+		 */
+		unregister_reboot_notifier(&sc->reboot_nb);
+		mutex_lock(&sc->state_mtx);
+		/* Re-evaluate current state after mutex re-acquired */
+		if (sc->state == SCMI_SYSPOWER_IN_PROGRESS) {
+			dev_warn(sc->dev,
+				 "Graceful request timed out...forcing !\n");
+			scmi_request_forceful_transition(sc);
+		}
+	}
 	mutex_unlock(&sc->state_mtx);
 }
 
-- 
2.54.0

