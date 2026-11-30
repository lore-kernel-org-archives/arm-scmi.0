Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050194;
	b=Cr7iLJnErlyo334z858zzyHMC2zZxTLSRf/Kh1MYvK35tTeQFWRqaJzSP8YXwjzY9xd2
	 UEi7FrnvuySiOEdBvoLTl+oXgSqZa4tUelMLuFuCqRmnskvYogGQ9uhNogt8HBhR98/4d
	 HaVKwnAPpRgaAf2FskOXH6WIZ8+X+Qq/MAR/a+Nk4hMUVtzmYiWMXKsf7hwKG3VnNMvb8
	 fkn/UsGaekSAWUSzdzUujTodUpI1ff+SZ5Uez4QzobxXoL/rTK642nj5XDFnOsCc02l8D
	 AjGBpsTXo+3aFUZLMTbbYF9b7oYnO6t5vm8JrGLSUaq6VUTPgJyS7kspwISam03/wtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050194;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PppPatvj2JXm3LEHpw7zclF5P2teQXFO38NpubCUG+U=;
	b=nA66w5lxP9NJ39nEZofvgLvzcvg1k+p10AMUTLcLqIpvmSsw/hV/AQ6pyvdrmsbqH1RH
	 ljTVGjJWZkcSsqUxNdwfipW5EagXyC6+cajxsbSzmdzINB1RmF2xwMMEABUH0RYOBuUsl
	 7iNPqw7ix37LfGdfOa6vd6xrue8VKdZDB/a9vZQegy6Mrd9wZa7Azp434QIVUNyzkqx+D
	 07WzeTjgVtAH1kE+1OLEeQXQwYsx8PaGvVX+mrTlUO5XoZAiY19ENjfGBKvHkhDotjhTM
	 2Dwrf07hXA+ct4Myqm+ffB8TMnSnMJsQ0z0JP/I/txSMMTvzgtLoWQ/JkTVa5Jk5R5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=U30xshJP;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81E26606A33D;
	Mon, 30 Nov 2026 14:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81E26606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=U30xshJP
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1EFF5169C;
	Mon, 30 Nov 2026 06:49:50 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 43A843F7D8;
	Mon, 30 Nov 2026 06:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796050192; bh=I2T84YhFm8dFl7fBkiRei4frqMuHli/rloV3li2Mixo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=U30xshJPAMktnF2jaA6sU1OqTLmipa9ncI947xuJVbUOGOF98WZXk9Dd8eVLe2WtJ
	 ysxjQ0kGVY113oHV9WcKQVZTJzRiFkKFJKF/x1zpq53Ju64bd6ukGpm8Cx/rc2OoiE
	 4roOKHjUTZ9AF6/5uPBYnHvhmq8x0HoJBXA4uTyY=
From: Cristian Marussi <cristian.marussi@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@kernel.org,
	philip.radford@arm.com,
	lui2012qwq@gmail.com,
	Cristian Marussi <cristian.marussi@arm.com>
Subject: [PATCH v3 3/3] firmware: arm_scmi: Ensure no reboot notifier is registered on suspend
Date: Mon, 30 Nov 2026 14:49:24 +0000
Message-ID: <20261130144924.343166-4-cristian.marussi@arm.com>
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

Register a reboot notifier only when the platform originated notification
payload embeds a non-zero timeout field and the requested transition is a
shutdown or a reboot/reset since it does not make any sense to register a
reboot notifier when a suspend transition is requested: it would never be
called and it could intefere badly with the forceful workers.

Fixes: 2c4b97fee94a ("firmware: arm_scmi: Add SCMI System Power Control driver")
Signed-off-by: Cristian Marussi <cristian.marussi@arm.com>
---
 drivers/firmware/arm/scmi/scmi_power_control.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/firmware/arm/scmi/scmi_power_control.c b/drivers/firmware/arm/scmi/scmi_power_control.c
index c4db5ed6c53f..72560f158a5f 100644
--- a/drivers/firmware/arm/scmi/scmi_power_control.c
+++ b/drivers/firmware/arm/scmi/scmi_power_control.c
@@ -241,7 +241,13 @@ static void scmi_request_graceful_transition(struct scmi_syspower_conf *sc,
 {
 	unsigned int adj_timeout_ms = 0;
 
-	if (timeout_ms) {
+	/*
+	 * Note that by the SCMI specification this field should be considered
+	 * valid ONLY for graceful shutdown requests.
+	 *
+	 * Make sure to ignore any buggy firmware requests.
+	 */
+	if (sc->required_transition < SCMI_SYSTEM_POWERUP && timeout_ms) {
 		int ret;
 
 		sc->reboot_nb.notifier_call = &scmi_reboot_notifier;
@@ -342,7 +348,7 @@ static int scmi_userspace_notifier(struct notifier_block *nb,
 	sc->required_transition = er->system_state;
 
 	/* Leaving a trace in logs of who triggered the shutdown/reboot. */
-	dev_info(sc->dev, "Serving shutdown/reboot request: %d\n",
+	dev_info(sc->dev, "Serving shutdown/reboot/suspend request: %d\n",
 		 sc->required_transition);
 
 	scmi_request_graceful_transition(sc, er->timeout);
-- 
2.54.0

