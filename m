Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726542;
	b=FMg2w1WBsRQ4J1QsQos2RENljGr7Z/f5AUmBn48y05/FB4vQVjQo4MSyGtjrEuHttt29
	 qLMlTR1NIQhbjeyMxhuKBVjfE6kBfZjdLfe3JF1kRLaO96V9XWFqBs4IVsZcocxIl2rSY
	 MDd2MqZvxVIuFAPu5t8VfsOJ90Zi4O/EXX4mO3IJ2zhXwzhDiN5o4Uhl705wMFtwSBt3v
	 Mrr1eZ2HBXIAvgEhJtvVSzCCI8h7A6t8T32Zdv2MBvSF6j7zTzFN0FDlkfo5OXx9Cet9u
	 3Ketv2Xgm0LQnVAKKniKfs2+RkgWYXjoFGEX2HZohOg9ZZj5uuFdqWephXwQufe3CUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=GKR5XFxBHeoR9y27J4BDP3NtE9EFM+SdpvPLzw0Bmt8=;
	b=LcrdsnoRO0aF+K4znESG2E/SG2ECvoGVL1bnqAWnBv7IjsFvMxl9XccpTc5zhkSaOulH
	 qjJYl20pkDODm9QCYilxcF3tC3Vd2H8SQF4bn0ZA0lIPkvU/NlxyLPUPUbVT1cDsWl/40
	 /VcRtrcu4qlBaHHno1Lcg+bLs1BmSlWRAYLFq3aAz2OKEGXPPFb2l4Wy/JRo8lmNg7VkZ
	 4d0KU6nAoRGyVZD3Fxh7v5uIyKCyGWefCSa4bdMg/hkwmMJquao+7xWIzi15wgUeEG0Ci
	 37a8rDyyxkLrpfIPTvlO2pcM6IkcpCM28hCozfCE8ub9ui6EoRHe1b+s2o/5KV2q4bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FLgBMCTG;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50876606A31D
	for <arm-scmi@vger.kernel.org>; Tue,  8 Dec 2026 10:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50876606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FLgBMCTG
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a32576da88so2621921f8f.3
        for <arm-scmi@vger.kernel.org>; Tue, 08 Dec 2026 02:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796726539; x=1797331339; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GKR5XFxBHeoR9y27J4BDP3NtE9EFM+SdpvPLzw0Bmt8=;
        b=FLgBMCTGvB8qlfKvs87P/X+X3cXK8r+b77/vDH0bklb9p/AgNvD9xMoksbhu7/1Sb8
         khGaXLQsbFW2YZ1WDCRvG/GvU8wtb3J2DJm4cUcBPODIOteMeRYRf5nyR5/yXn+zmYIy
         LYIbvIJ1ZLLY6IVZUfyKls/Dk7sgEoHWk3Xmquv06gGwV7qahYvsKnBoRSbcKo94pOxA
         AzItZVMljjE7/5qZ5yLs98NApQ9QeD1lSmMofRuXoiqwj76zXGTyLusP/chuG+0itWzc
         6GU/WGuj8eFGxwVnIHEEWQ5N6CeXMejFwF14O+aE3PRYREEmijwChDoUw/vmIpBcM2XC
         1fcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726539; x=1797331339;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GKR5XFxBHeoR9y27J4BDP3NtE9EFM+SdpvPLzw0Bmt8=;
        b=l93DE8wZN4BY1VvWiAV7LLW4yyecsezv2ltLCsQayio1UYa+eTcn/EwfYeLKYg63ge
         x1uRuI8bTlMDmJhsLf6KCuNT+mkel73U1FJ5fJJ/sBaKaoZk82w0l45mzAR8hrAghIlP
         6ejPwBkHn4842UHDVT89xyOLsgOTpnWehFqVm6GpY5VSRB8IY697ljkbKsojqTQRtVdR
         U3yBNJWnk/8/8WwcwrsO0ummbuDlAHYwTn+AWnpYf0jnMOXfStZ8pOnymCq3QApeu51c
         iX7bjPAkEdB86eQ3lpYjeODPPGOJxPQwD7/xtjizoy0UMtPycwrL33XRJ5VqaHu+PBfb
         nRNw==
X-Gm-Message-State: AB4q+uG/srw4OvCajkOFQI7Jgn3zOUHg5le5IRmRaSHzZI66bAlAfLRi
	Km6XXrIQ8EYzEYbgR4UCNX6+Xu/kJb7VqGpkUbTpkQg1yHqUULS5n2FUQt3CODosbITG0WO+ypk
	zIMmY
X-Gm-Gg: AZFdTZfvlc8zPIPbMm74JBsVh2QtOU8GvZa3OYABoKutb1x9fKFj5ROyaLV2o7FM0nm
	hFyxoFRntNjTLdw2TPsdMJJwUMbEuMBhaAOYNivSHwbIa4fPX6t0IRSEbHiZVMy6Wktlllrpa/+
	fpAhatDW4NdTVD0FfYy/sscfDuWL4EuIOsg/gnhTblpO4h6R2f7woryVyfbJI+tI9NnjFIszFmy
	3+HTeYwFnxCOPCrufccj+XVx8a+IGfAVdDiVxnf/pbMQ8TVzB44MGHJYQUvTmJJF1p3SFjxocBA
	jSzsDKFOiLmuUaaLl5RA8UM9qEElv0yHYoX54ypZJZOximUDRv/ey9zihlRXfBkRFbUaOtaXhuB
	3n2AcDCDToopZZRn2+jli61n8ybDalpZ8r5/JnGvWfhiZO7DCzqJptMk/A66QAqBHAtLbVMU1tr
	5899kxPONtYunaMtADnesMG97mjVwHryGup56BMbbTfiKpxuVp1p/T6/ydCUVyMg3IK9wL8fpLH
	scC3bGG0p4j+ZQr1VH4CCRH20Bp+K2u7Z07kDYp/vnFQFjpioYNoWlr8nABpe3Qd33DeWN792hA
	O/kbNC7TNXJVNfx4F2BbjHTe3IYLyupmELIFXoz4koIKrq6vd+A8caq35B+gcg==
X-Received: by 2002:a05:6000:4a0e:b0:490:2033:1477 with SMTP id ffacd0b85a97d-4d1eb403ae9mr28039160f8f.56.1796726539486;
        Tue, 08 Dec 2026 02:42:19 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:c12:13d0:cda8:4192:43e5:8e34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm29031670f8f.28.2026.12.08.02.42.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:42:18 -0800 (PST)
From: Nicolas Belin <nbelin@baylibre.com>
Date: Tue, 08 Dec 2026 11:42:06 +0100
Subject: [PATCH] firmware: arm: scmi: Mark the mailbox P2A channel free at
 setup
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-nbelin-scmi-p2a-free-v1-1-030e1cbdf4de@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAP3eF2sC/x3MQQqAIBBA0avIrBvQWVR0lWhhOtZAmShEIN09a
 fkW/1conIULTKpC5luKXLHBdArcbuPGKL4ZSFNvSI8YVz4kYnGnYCKLITOjGQdvnR6cDT20NGU
 O8vzbeXnfD+KAxlVmAAAA
X-Change-ID: 20261208-nbelin-scmi-p2a-free-187dac07caf6
To: Sudeep Holla <sudeep.holla@kernel.org>, 
 Cristian Marussi <cristian.marussi@arm.com>, 
 Jonathan Cameron <jic23@kernel.org>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 clegoffic@baylibre.com, Nicolas Belin <nbelin@baylibre.com>
X-Mailer: b4 0.17-dev

The platform only writes to a free P2A (platform to agent) channel, and
the agent frees it after reading each message. Nothing sets a channel's
initial state, so it can start busy, for instance when its memory is
left uninitialised. Such a channel is never freed, so every message
sent on it is dropped.

The agent owns the P2A channel while it is busy, so free it at setup,
before its mailbox is requested.

Fixes: 4d09852b6f01 ("firmware: arm_scmi: Add support for notifications message processing")
Signed-off-by: Nicolas Belin <nbelin@baylibre.com>
---
 drivers/firmware/arm/scmi/transports/mailbox.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/firmware/arm/scmi/transports/mailbox.c b/drivers/firmware/arm/scmi/transports/mailbox.c
index b12bd07c2867..2c2c904236e0 100644
--- a/drivers/firmware/arm/scmi/transports/mailbox.c
+++ b/drivers/firmware/arm/scmi/transports/mailbox.c
@@ -212,6 +212,9 @@ static int mailbox_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
 		return ret;
 	}
 
+	if (!tx)
+		core->shmem->clear_channel(smbox->shmem);
+
 	cl = &smbox->cl;
 	cl->dev = cdev;
 	cl->tx_prepare = tx ? tx_prepare : NULL;

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261208-nbelin-scmi-p2a-free-187dac07caf6

Best regards,
--  
Nicolas Belin <nbelin@baylibre.com>

