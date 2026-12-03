Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796340566;
	b=oxMjYiNFTy/KjgVAjXQAZ25tOguI++Go7pkgrnkJnk5PTXCwb/WZRU/EmG1bxo04QW53
	 uGIVpzJ9JvxcOyQJZWk/ngLkyLo4lvKsiMxoDKBCQmwC2RBw0Y5K6hASusMTocPrwvphk
	 JJrM9LFD8RHK5hjgKPmBjns2Y4UtcD5AuFyIRoE4vu8WhOoWc3vplRmA8Y1m+CvhYv6We
	 KQdYF8F5HuqlHaaN1L+Y3wGlcFK6XmXECUZW1qRAw2MH/AKddejUeUy3kXNuIEdVWSgmH
	 cKcZpPL+dLVQgkHfcbaUFKTmDbaKCq5yabSCg9XDUpmpQp9bHI9QhhyHXAxrfEoTiLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340566;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CnFULppqQd70xQ88s0sUXDpHEwGQY4j5rxqidNGHiyw=;
	b=LlTMgjyueN2sf0/eCIguhVHay6kt13InR+tg6QvJg1Kz9coU2aB45+fefuT/IU8kyHlr
	 eYRpfDio7JiibXZsxw6bbYf2SyVVdizR8yJlP6huFkH2NFEBj2F9gEiIc9S/Z17+qnbAu
	 gTM5FoTtyF6FN+vZydMyvXnKtsb6/S0lx1zRC+b77Qk1zytPVKeb5rs0c4QGhrx89FO77
	 2sR8W7TGIjqDgH6iGIRyvqArjG0R7e3hrtdzT7okOYKh4gX60NOrWyEQyDourph0fnR3i
	 01b7Oy7WqNEOFk4MgRw6JKp9Vk4Sj5R8v5fH2Bhg5+1gR7Af+xrrOykDFSTIxD02/Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNKsPNcf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF16606A32C;
	Thu,  3 Dec 2026 23:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNKsPNcf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796340566;
	b=ylDUoLFM//8U82e3wFS6Di4FGw1USDtP+CSl6ESbAUvR7os5tYyRr+VzGgGS4eWFEs17
	 gRWa9wkCfWv+AMc7coT3uQGj7+R8Q9uRmphHIpRNkcHrnrFi/a9PR1N7vwtAR/BJ6DyIR
	 cxETHSgNMjjZHhmD//Ldz4p0YsDPxmFCxeyJIYxEPMwd9TkJK7V7fWBAVSasVUwBWlEC9
	 lK4fdgsIP7FH5VwqxtAhcE2/bRjlxUL7Uvv39TtWL0pfKoJgKX2O+Ew3qKDt9eocIb1Or
	 GqJpttOyJ4okmzSAvfC8hDq0NkjyKDymq4Sp30mKFmddxRnRi5FiJrnt6sYNSiZQZeQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796340566;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CnFULppqQd70xQ88s0sUXDpHEwGQY4j5rxqidNGHiyw=;
	b=mbnxeoJBwksh2SgRlYQubaRDTSm+T814ArJXHHdwNR7hiRtGGHpvt/QDicd9ufViMjjO
	 WT0s8cYbFrkJY2/KPHh2euSf0lnsfEfrYOLdz5NZXbEBjGaQ+XYPXiAp+6OSIuVQokQQM
	 mkPBCkTjmoVSvkEgPqJCBF3skBo0ntdAXwGZ6Kg6X/aRL124nX5FzUqpODxdETo+GdG4a
	 YxM6Jaj8RvEmTS0wVelBPayvvlThbZBC/rCkd9AZA7mFD2aUF0wCGapGcqVjZS5UcVFvv
	 dlYOEpLds+3UELxTwJG+ziVFeD5GI6m27B9LDxduUPXjQP9pkoHaKsMyg6GRenUr0sQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF7C71F000CE;
	Thu,  3 Dec 2026 23:29:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796340566;
	bh=CnFULppqQd70xQ88s0sUXDpHEwGQY4j5rxqidNGHiyw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=DNKsPNcfMCvcfZzF4/A+I6hMeEiLDGIP06RlywQgvsT/IpGNg2TAF6vmjqVoh1yR2
	 dr73e4r63MRCKIYpuTVFR83REG3jJxY4szGUsxM2Gh0sWw+FguSsOzh2jPBEqxoFzb
	 JfjvSKdgjD9P2KtrpPfMJ2u02jbyLF8GhdXhba3W1AIJfQvX+RIjvWHMuqo0X0+5zo
	 +NBvdXHWLAZPTXOKPqxPEJDbYhYjyXAXFQCvxDyLcj6+MzfYB5uyQfhOTbJH6hyBdp
	 7MpGP1SOFqXBgIEEEoLKGMz8Q3CS8GSrqhodu2XG0hsnq96mEU1xyquvgndIQvsv87
	 iPKCDm7WVGUpg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4E0D141334;
	Thu,  3 Dec 2026 23:29:25 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 17:29:25 -0600
Subject: [PATCH] firmware: arm_scmi: imx: Check syslog reply length against
 word count
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-kbug-l1808-v1-1-bc6587da52ca@gmail.com>
X-B4-Tracking: v=1; b=H4sIAFT7EWsC/yXMTQ5AMBBA4avIrDVpK+rnKmKhjBoEaRFJ4+6K5
 bd4z4NDS+igjDxYPMnRugSIOIJ2aBaDjLpgkFwqIXnCJn0YNouc56xIVaYbnqBUKYRgs9jT9c2
 q+rc79Ijt/h7gvh8CfB+9bgAAAA==
X-Change-ID: 20261203-kbug-l1808-9567ba03e265
To: Peng Fan <peng.fan@nxp.com>, Sudeep Holla <sudeep.holla@kernel.org>
Cc: Cristian Marussi <cristian.marussi@arm.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 arm-scmi@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796340565; l=1986;
 i=zzjas98@gmail.com; s=20261126; h=from:subject:message-id;
 bh=X4mFNMuHObTcQGUav9Xg86BFUuXQo0ejT1WFnAcJaDY=;
 b=AWvB9pCKIIClXa/aF9fDZJjNQFbZ6japazlbMutqZPDDLh3/fdowzp5Ji0TZCeCbiM15hwgDX
 NuDhfYsNnKDAoWQBfJYmW8z6e1kVULV48ppMGwz8d4RFRQu81HzaN9L
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=JH1SXIjc6vLfCjl6NzH9q8FTNJnOj4FyHWYhz1uELOE=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261126 with
 auth_id=1645
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

iter_misc_syslog_update_state() takes the number of returned words from
the SYSLOG_GET reply and the iterator then copies that many words from
the RX buffer without checking the reply length. A reply announcing more
words than it carries copies stale data, or memory past the RX buffer,
into the syslog dumped to debugfs. Reject such replies.

Found by a static analysis tool.

Fixes: 4fa62e80c7db ("firmware: arm_scmi: imx: Support getting syslog of MISC protocol")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The patch is against mainline. In linux-next the file has moved to
drivers/firmware/arm/scmi/vendors/imx/ by 49c49ca0c4d0 ("firmware: arm:
Group interface drivers under arm/"); the changed function is identical there.

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.c b/drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.c
index ed7499d72f19..ad338fc23f72 100644
--- a/drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.c
+++ b/drivers/firmware/arm_scmi/vendors/imx/imx-sm-misc.c
@@ -446,6 +446,10 @@ static int iter_misc_syslog_update_state(struct scmi_iterator_state *st,
 
 	st->num_returned = RETURNED(r->numlogflags);
 	st->num_remaining = REMAINING(r->numlogflags);
+
+	if (st->rx_len < sizeof(*r) + sizeof(r->syslog[0]) * st->num_returned)
+		return -EINVAL;
+
 	*p->size = st->desc_index + st->num_returned;
 
 	return 0;

---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20261203-kbug-l1808-9567ba03e265

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


