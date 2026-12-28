Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491004;
	b=pYWwoR5MNQpBxocUA6DB16Q22Xk9YSwlP/6VGFKDLbMgcwKQevGP/Imt59SAyausD18b
	 t1NWniuUW6OU/lHssmrZMXs400u4cmJgrMdYXRZr9o+2herUVeDl+8UOahfPg8kJHsObF
	 BcGKXnd403X5gPNxenhbmJxiAfVHm+9o24rWELaAb8mEjA48tBNyBAOeRkOsDUGFXTH2n
	 mMyiHFSHdI5w7axcX02MsgOlU4Py0xUvQVvXMD2DfKvj3o0jIkaLsdnyqdLfAwxsL76uy
	 EzQlhnUgADrlOdv+s9vU1+iIW+kQ1EmXi70EJ3nRa0YxIbsB2pqTSToyKbwRPfBqeGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=JKwYukDfJF0H8WSQ7t6DtSodqNiedPKcxSV2yHtoI3g=;
	b=DDieWpcaRBPAg37gds4R5QhAwktbh6ddcgGDaFdnZKs8Ns7VOfwZ8knYA1zMr7z6HNWQ
	 IwvFsmN4QKzB8QCBnNqswvRp84h3S8kpHLax4PbNL58UtG9t6CYhvohCZP0aKfL6zowyo
	 jAONJ8SGLucbBmLy//MxlMog5Z7kiGlSEiVHcQRKC/S/SD+LyVGdjFCorB6FjMUYzfWel
	 eQ0enLr/9PKKUNzkYEit5iY5VX/yRyUW0gx6J2qpaGoNSmJI0RcPcFFqxxtfwRUGuMsOP
	 6MxZbNcsGhWHQupiPuqwZPbaEOg6LvSWqVI8teq27jph/hfBDPHghmgxrFXsC/CG3JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ltJPdicS;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D50E7606A335;
	Mon, 28 Dec 2026 20:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D50E7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ltJPdicS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Transfer-Encoding; bh=JKwYu
	kDfJF0H8WSQ7t6DtSodqNiedPKcxSV2yHtoI3g=; b=ltJPdicSRj7EQG1jsAgyw
	EcJSqUKvuQw7MYfUq4yvN4HjYGs3lnj3MesgnLBxN7c3XNBxhUmBhIOcW3Cz4qsu
	C8kCtjp9a4EKV6NXBaEeZZAPUPDas4I0XIsbV7GfzmmDB2XVJqWz6A2iH5Skl4vp
	u+U52X3mQpba6/OxFvEsEQ=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web2 (Coremail) with UTF8SMTPA id yQQGZQBXsrdtyzJry8gqAA--.19850S2;
	Tue, 29 Dec 2026 04:49:49 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] firmware: arm: scmi: Avoid deadlock on graceful shutdown timeout
Date: Tue, 29 Dec 2026 04:49:46 +0800
Message-ID: <20261228204946.69332-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:yQQGZQBXsrdtyzJry8gqAA--.19850S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGr1rWF1rJrWDCw15XF47Jwb_yoWrJFyrpa
	98Ca9rGw4kXw45XrnIvF4UZF1YgF4kKrWDJ34rKF9Fyan8JF9Yy3yxJryrKF4rCr92vr1Y
	va18Xa4kur45WaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Sb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6r
	W5McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6F1l42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r
	4UYxBIdaVFxhVjvjDU0xZFpf9x07jvsjUUUUUU=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/

A graceful shutdown can reach scmi_reboot_notifier() while the SCMI
timeout work is running. The notifier waits in cancel_delayed_work_sync()
while holding state_mtx and the reboot notifier chain read lock, whereas
scmi_forceful_work_func() acquires state_mtx and calls
unregister_reboot_notifier(), which takes the notifier chain write lock.
Dropping state_mtx alone would still leave cancel_delayed_work_sync()
deadlocking against unregister_reboot_notifier().

Use non-blocking cancel_delayed_work() in scmi_reboot_notifier(). In
scmi_forceful_work_func(), unregister the reboot notifier before taking
state_mtx so any in-flight notification updates sc->state first, verify
that the transition is still in progress under state_mtx, and release
state_mtx before triggering the forceful transition. Also initialize
forceful_work once in scmi_syspower_probe() so it is initialized before
register_reboot_notifier() exposes the notifier callback.

Fixes: 2c4b97fee94a ("firmware: arm_scmi: Add SCMI System Power Control driver")
Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
---
 .../firmware/arm/scmi/scmi_power_control.c    | 25 +++++++++++--------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/drivers/firmware/arm/scmi/scmi_power_control.c b/drivers/firmware/arm/scmi/scmi_power_control.c
index e791a2067..fc6482f66 100644
--- a/drivers/firmware/arm/scmi/scmi_power_control.c
+++ b/drivers/firmware/arm/scmi/scmi_power_control.c
@@ -140,7 +140,7 @@ static int scmi_reboot_notifier(struct notifier_block *nb,
 
 	if (sc->state == SCMI_SYSPOWER_REBOOTING) {
 		dev_dbg(sc->dev, "Reboot in progress...cancel delayed work.\n");
-		cancel_delayed_work_sync(&sc->forceful_work);
+		cancel_delayed_work(&sc->forceful_work);
 	}
 	mutex_unlock(&sc->state_mtx);
 
@@ -182,19 +182,23 @@ static void scmi_forceful_work_func(struct work_struct *work)
 	struct scmi_syspower_conf *sc;
 	struct delayed_work *dwork;
 
-	if (system_state > SYSTEM_RUNNING)
-		return;
-
 	dwork = to_delayed_work(work);
 	sc = dwork_to_sconf(dwork);
 
-	dev_dbg(sc->dev, "Graceful request timed out...forcing !\n");
-	mutex_lock(&sc->state_mtx);
-	/* avoid deadlock by unregistering reboot notifier first */
+	/* Let any in-flight reboot notification update the state first. */
 	unregister_reboot_notifier(&sc->reboot_nb);
-	if (sc->state == SCMI_SYSPOWER_IN_PROGRESS)
-		scmi_request_forceful_transition(sc);
+
+	mutex_lock(&sc->state_mtx);
+	if (system_state > SYSTEM_RUNNING ||
+	    sc->state != SCMI_SYSPOWER_IN_PROGRESS) {
+		mutex_unlock(&sc->state_mtx);
+		return;
+	}
+	sc->state = SCMI_SYSPOWER_REBOOTING;
 	mutex_unlock(&sc->state_mtx);
+
+	dev_dbg(sc->dev, "Graceful request timed out...forcing !\n");
+	scmi_request_forceful_transition(sc);
 }
 
 /**
@@ -224,8 +228,6 @@ static void scmi_request_graceful_transition(struct scmi_syspower_conf *sc,
 		if (!ret) {
 			/* Wait only up to 75% of the advertised timeout */
 			adj_timeout_ms = mult_frac(timeout_ms, 3, 4);
-			INIT_DELAYED_WORK(&sc->forceful_work,
-					  scmi_forceful_work_func);
 			schedule_delayed_work(&sc->forceful_work,
 					      msecs_to_jiffies(adj_timeout_ms));
 		} else {
@@ -352,6 +354,7 @@ static int scmi_syspower_probe(struct scmi_device *sdev)
 	sc->dev = &sdev->dev;
 	dev_set_drvdata(&sdev->dev, sc);
 
+	INIT_DELAYED_WORK(&sc->forceful_work, scmi_forceful_work_func);
 	INIT_WORK(&sc->suspend_work, scmi_suspend_work_func);
 
 	return handle->notify_ops->devm_event_notifier_register(sdev,
-- 
2.25.1

