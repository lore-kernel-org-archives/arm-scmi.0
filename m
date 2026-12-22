Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903181;
	b=jZ1Egy/thJFzqi/M7quytX9c3J+aoeRK5o7h2XhAf6/PCv99uuHC0ooIiVhFzllcVm0k
	 jFdPVrYSvNSXaZwKyUqivnZ1WVvPekQZTSEf+8Qk7Jl3HRqpmaSkgTMdqJTXABwtnM/wh
	 Tv8qLw+0ncT8UyzS39Pc7NgOZhD+kfp4KPR2ys3u+W5m1CXRnSgRwgTs0hRBZwLP3Ee2L
	 HH2EQiTKm0KLEocnRKm+xSuwfsg2DhqSEWXIDpLHZ/U2UF6JdumSBk5JH+cSsu1cDOyUc
	 R5KtpuhsqOBtM6CeV/nl+F28jljukxHHouFZyMpH2k3m8Xbb+g2SaUnUEaY0L4pgkjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903181;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ws2f8jEEQuELA+rPkJ6PPmyOC7LswRcAWodYMetUs1c=;
	b=bGhWwO2ZHHwl+4yXPTQsg/ifjE+88qJYIbrRdsNd0EoCRPELtSHjCDQsijMLGOZAwheJ
	 x8bHDMm+5mzck9F1wXp/SeBw0VX6tt9+iy5DOq9JdLNlFMqRz5ZpQ67jwkzpcwiMOsKsW
	 7HbKJGtD/01Rhy2axhadW8/Lg6cgQkuBv1YsCnXd1enEJkX9LDZOlvLKf6RFJW4mJR5lK
	 jaMVS8tUceTlHS2B0mb+5itB7iAYewU/Q7SH+XSJ3/8Xm88KWWhxQEz4GSNSHLsX1zYss
	 ryx6xzITmNwbuTxZccqKctLq1hARBXRQx4EMtTNmOHSsIpvRX/gcQRnE/aw1rocVLug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=PNCWfFSr;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E197606A31A;
	Tue, 22 Dec 2026 01:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E197606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=PNCWfFSr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=ws2f8jEEQuELA+rPkJ6PPmyOC7LswRcAWodYMetUs1c=;
	b=PNCWfFSr5C/cS0mQvVKw54C5hKB/2MlqO7Lqa9kUMaWsw9DFoV/qpZTV5j2aXo
	QeBS0uvi5pM2sMv1A8D/31UUFKabz3MwLSt4to+FqtmOF+m0dDxwYqF0WJ233Yav
	79xB5PcsaE3Hh9p6/bhAvNDWkehEUMLGkeMz91BLtG3Uw=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgDXhh5I0ylrbai_AA--.45137S2;
	Tue, 22 Dec 2026 09:32:56 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wDHzl5F0ylr_+YcAQ--.2827S2;
	Tue, 22 Dec 2026 09:32:54 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Cristian Marussi <cristian.marussi@arm.com>, arm-scmi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH] firmware: arm_scmi: fix state_mtx deadlock in reboot notifier
Date: Tue, 22 Dec 2026 09:32:53 +0800
Message-ID: <179790317337.243262.6633818325144936239@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgDXhh5I0ylrbai_AA--.45137S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxGw13CFyxJFyxZw43tF1kKrg_yoWrZFWxp3
	Z5Ga9rJwsYq3y5Xr9Ivr4UZFy0gFnrGw4DAryfGasrZan8trnxK3y8KFyrKa15Grn2qryS
	qw48X34kCr45CaUanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBSb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUfGNtDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcJCGspRzUN-QAAsE

scmi_reboot_notifier() acquires sc->state_mtx and, upon matching a
reboot or power-off notification, calls
cancel_delayed_work_sync(&sc->forceful_work) while still holding
sc->state_mtx.  Meanwhile, scmi_forceful_work_func() acquires
sc->state_mtx before calling unregister_reboot_notifier() and
scmi_request_forceful_transition().  If forceful_work begins executing
before scmi_reboot_notifier() cancels it, both paths deadlock on
sc->state_mtx.

In addition, scmi_reboot_notifier() runs under the reboot notifier
chain's read lock, while scmi_forceful_work_func() calls
unregister_reboot_notifier(), which takes the chain's write lock;
calling unregister_reboot_notifier() unconditionally from forceful_work
while scmi_reboot_notifier() waits in cancel_delayed_work_sync() would
also deadlock on the notifier rwsem.

Transition sc->state from SCMI_SYSPOWER_IN_PROGRESS to
SCMI_SYSPOWER_REBOOTING under sc->state_mtx in both paths, release
sc->state_mtx before calling cancel_delayed_work_sync(), and only
unregister the reboot notifier and trigger the forceful transition when
scmi_forceful_work_func() performs the state transition itself.

Fixes: 2c4b97fee94a ("firmware: arm_scmi: Add SCMI System Power Control driver")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 .../firmware/arm_scmi/scmi_power_control.c    | 32 +++++++++++++------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/drivers/firmware/arm_scmi/scmi_power_control.c b/drivers/firmware/arm_scmi/scmi_power_control.c
index e791a206768c..86b33655cf2e 100644
--- a/drivers/firmware/arm_scmi/scmi_power_control.c
+++ b/drivers/firmware/arm_scmi/scmi_power_control.c
@@ -121,28 +121,35 @@ static int scmi_reboot_notifier(struct notifier_block *nb,
 				unsigned long reason, void *__unused)
 {
 	struct scmi_syspower_conf *sc = reboot_nb_to_sconf(nb);
+	bool cancel_work = false;
 
 	mutex_lock(&sc->state_mtx);
 	switch (reason) {
 	case SYS_HALT:
 	case SYS_POWER_OFF:
-		if (sc->required_transition == SCMI_SYSTEM_SHUTDOWN)
+		if (sc->required_transition == SCMI_SYSTEM_SHUTDOWN &&
+		    sc->state == SCMI_SYSPOWER_IN_PROGRESS) {
 			sc->state = SCMI_SYSPOWER_REBOOTING;
+			cancel_work = true;
+		}
 		break;
 	case SYS_RESTART:
-		if (sc->required_transition == SCMI_SYSTEM_COLDRESET ||
-		    sc->required_transition == SCMI_SYSTEM_WARMRESET)
+		if ((sc->required_transition == SCMI_SYSTEM_COLDRESET ||
+		     sc->required_transition == SCMI_SYSTEM_WARMRESET) &&
+		    sc->state == SCMI_SYSPOWER_IN_PROGRESS) {
 			sc->state = SCMI_SYSPOWER_REBOOTING;
+			cancel_work = true;
+		}
 		break;
 	default:
 		break;
 	}
+	mutex_unlock(&sc->state_mtx);
 
-	if (sc->state == SCMI_SYSPOWER_REBOOTING) {
+	if (cancel_work) {
 		dev_dbg(sc->dev, "Reboot in progress...cancel delayed work.\n");
 		cancel_delayed_work_sync(&sc->forceful_work);
 	}
-	mutex_unlock(&sc->state_mtx);
 
 	return NOTIFY_OK;
 }
@@ -181,6 +188,7 @@ static void scmi_forceful_work_func(struct work_struct *work)
 {
 	struct scmi_syspower_conf *sc;
 	struct delayed_work *dwork;
+	bool force = false;
 
 	if (system_state > SYSTEM_RUNNING)
 		return;
@@ -190,11 +198,17 @@ static void scmi_forceful_work_func(struct work_struct *work)
 
 	dev_dbg(sc->dev, "Graceful request timed out...forcing !\n");
 	mutex_lock(&sc->state_mtx);
-	/* avoid deadlock by unregistering reboot notifier first */
-	unregister_reboot_notifier(&sc->reboot_nb);
-	if (sc->state == SCMI_SYSPOWER_IN_PROGRESS)
-		scmi_request_forceful_transition(sc);
+	if (sc->state == SCMI_SYSPOWER_IN_PROGRESS) {
+		sc->state = SCMI_SYSPOWER_REBOOTING;
+		force = true;
+	}
 	mutex_unlock(&sc->state_mtx);
+
+	if (force) {
+		/* avoid deadlock by unregistering reboot notifier first */
+		unregister_reboot_notifier(&sc->reboot_nb);
+		scmi_request_forceful_transition(sc);
+	}
 }
 
 /**

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

