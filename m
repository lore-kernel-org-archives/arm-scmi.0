Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226883;
	b=1K6SNkCYzdr6iqxEtGbkg95k0iWs6l6LZm2bvG8lMYpURk70389vm/asB92Ga5c2dSkr
	 cY6mtH8C+hT4xjr+BQOytASBL2MaN9NvWzP8Vhrq6jLL+O59nDzh+0BvN9Oy4tRsFXNKs
	 r5w+HrMwJpiGQrm9uAB1NePmxdrEsEzO6UaONURJ8PhwlzdcLcHvCCYh1PZnC2y3XaGjL
	 YdOLUrexgxcskYt7/cIHUgkVsFIkYk4638FP/mWNRkfC4iANOU+kqfmhmwuR9urSGuaV1
	 8b1rmZUK4fk4SjkAMPc6nr+YrFXr4ditgjRu/yEM1hDkBsiHZTsJqrC9vgPPMoSLPKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iN/MSzvHVOlL4wzZnMdHRhiKpz8bw4hKxL3dwXs66Bk=;
	b=EfDNa96s17icRKqAlGQmeMZe1XNPGywvttEgEC0YCO9qBnxMpH4kLNRh+o62x/6pKi97
	 OSZeJ+D30yaeSzcgD1tTaqOBcXs4mLHpUCS0ucMW9Ho4fEYVkKftOnGgVxzjnkGKBRkfH
	 CLPh9tuF+mGoMpjMCZMS8N8fQuIOGZpe3COg9MO6MqyB4ihRWsLZFSE+k+sPWjpQ1w+k0
	 0JtT3uZqW3Rhw69NjFeyhUpy8rNnqUfivTzp3LerbGPuY0N8DLyeVmiPTldqum0NvyfFo
	 m24dT2NyXYq1aB/v0dpcdZzVpC8oq0pww048iOyUwe5aKzzWn/2wAVKwQKsZqM5p0tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NbAvW+tO;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492EB606A684
	for <arm-scmi@vger.kernel.org>; Wed,  2 Dec 2026 15:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 492EB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NbAvW+tO
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so11251750f8f.0
        for <arm-scmi@vger.kernel.org>; Wed, 02 Dec 2026 07:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796226881; x=1796831681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iN/MSzvHVOlL4wzZnMdHRhiKpz8bw4hKxL3dwXs66Bk=;
        b=NbAvW+tO3AyU/d4rMN5lzzxJP26DlwqanWH6q92c41ogUbLPDxxnumC/WBsJo5KEdz
         reOshSqHGII6W0u/X5EwCiN00Wrn9tS3xzK18/Y8XJbiW3OdIL1/Q9z4PxeVK18Q9xJo
         rNLRoPF7WeA9VcnHB/WhX+kCbykpznK2zL3Yk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226881; x=1796831681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iN/MSzvHVOlL4wzZnMdHRhiKpz8bw4hKxL3dwXs66Bk=;
        b=jdfJjYG3MT15rjtzu4ZDI8bAVwVy1Y2Uj41ipuqoSg6BVEW5U3BDKZYNLe2UHWt4Ka
         tjGQoELN6OWzRsvw0BR0F6gd/P5423b2PC5ZyFEcq3DFiD3g3QU7vUnWAgxTMS1m+A0R
         TEkDeqMXhjgWqNfakJaT8JZlxYXwhZA9E9b7cFLoflY9ef5MlfkCJWBiHpeiwUjTLocX
         InGQnOLRgDzhEhP6QQTAtR382G6fFXGT4J3rH8vk0yiIFuyIm6x1ZFFtX5AnHBru8eJG
         xbSNHuF1st2aIBySGVjacMH5xOBOCr9/GbGeiFKo0cdvVAW7kdJGek5IBHpPZzvOQfko
         un9w==
X-Forwarded-Encrypted: i=1; AL+hErFWtGop6w73PL5y9gKiRGzmMPpWCTTXvy9Yewn24rFBzN2Qxv/SgtNgDi2/2CWH4jV3xKom3LMxWg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9GJi4Hf44i3p8hDoL6D8Mrq/I9lcd6BtKmAZvZRc2lpJ8JD8NZ
	GxkQNA4PE+Hb3Tit/BBxbMFG0m3SwZvCcCeuF7bacLLuKLVbkpPFGayv+GuaDUwcdlM=
X-Gm-Gg: AZFdTZd25dnVK8o/rb+/fR+CqqFNIzQgw8SRuigUtZuPOF7cvHTvOsGOEp6eCvK5WEZ
	Kyl2tbWqzsTG9o9U1ZV7P/EW534tossrc5iHW+OFaYSnYugvn9HqlKdVDfJdBsiqQ1aEeukF1O8
	MBx2kbXQa5GGdrEHIQeLhewGG/BnLLihp25lt8R3/OEfsN/Y8WXYC2BA8Q7HwSREf/zKtCMTiAh
	u0qr/sWi7OxlsBP4nO0AoNInnjJl4thLClwbobWIXoJ73il6rYAGgK/lOGZsnp4LNSSjUdbjgAF
	MbA18nq92qzTH24m6WwNsu5dE5PvBp4f+CobZ7xpZh1RF4kcBMjIyMFIs2gnQ20CnPQRzuk/CWh
	I+eVtMof9G/elRJgd9CWWOJMu76fD0Z7fiBmPCIBa4CImrvB0UpV+UYYzCXXBKJEdbiBlkZhCnk
	KSjpCuPgfgdpCTbIxSBOCiUuZbLYaDtcmNYaxigTVG5uqnOIQ6llEdZl+tNKcFyw6oe0b7A0Heg
	ThdBw/b5YwN4oVg5b8sqycMQo3H7OIiM4qKfIShJZ3FcE4CJmPOIUFFEFB26sGFBM9E+WXn7ip0
	hQjmy28EirabxhfMgW7bOG6G3uPWNHeJLAJ+FrgEV75rae/OiDyuCVB/EruZIJWQm9LLYGPbnoT
	aeJlh+ZyLGZoR4++cNpYs
X-Received: by 2002:a05:6000:29d3:b0:4a2:6542:989a with SMTP id ffacd0b85a97d-4abb4b85a5cmr49520363f8f.52.1796226880643;
        Wed, 02 Dec 2026 07:54:40 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm88736914f8f.55.2026.12.02.07.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:54:40 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: Peng Fan <peng.fan@nxp.com>,
	linux-amarula@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	michael@amarulasolutions.com,
	arm-scmi@vger.kernel.org,
	imx@lists.linux.dev,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	stable@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Sebin Francis <sebin.francis@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-clk@vger.kernel.org
Subject: [RESEND PATCH v15 1/2] clk: scmi: fix SSC spread conversion
Date: Wed,  2 Dec 2026 16:54:26 +0100
Message-ID: <20261202155430.918884-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202155430.918884-1-dario.binacchi@amarulasolutions.com>
References: <20261202155430.918884-1-dario.binacchi@amarulasolutions.com>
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

The spread_bp field of struct clk_spread_spectrum holds the modulation
depth in permyriad (1/100 of a percent), as documented in
clk-provider.h and in the assigned-clock-sscs binding, while the i.MX
SCMI OEM extension expects a value in tenths of a percent, as pointed
out by Peng Fan.

The conversion divides spread_bp by 10000 instead of 10, as reported by
Sashiko, so any valid configuration is truncated to 0 and the hardware
is silently programmed with no spread at all.

Divide by 10 and fix the comment accordingly.

Fixes: 77369b1e6a37 ("clk: scmi: Add i.MX95 OEM extension support for SCMI clock driver")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260901155657.6A5981F00A3A@smtp.kernel.org
Reported-by: Peng Fan <peng.fan@nxp.com>
Closes: https://lore.kernel.org/r/ZR6PR04MB375776A27E98F140534E8F7FE488B62@ZR6PR04MB375776.eurprd04.prod.outlook.com
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v15:
 - Add Cc to stable.

Changes in v14:
 - Add Reviewed-by of Peng Fan

Changes in v13:
 - Divide spread_bp by 10 instead of 100 as requested by Peng Fan.
 - Rename the patch title and reword the description accordingly.
 - Add the Reported-by/Closes tags for Sashiko and Peng Fan.

 drivers/clk/clk-scmi-oem.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk-scmi-oem.c b/drivers/clk/clk-scmi-oem.c
index be11d359b4ec..c1ebbdc6bbc5 100644
--- a/drivers/clk/clk-scmi-oem.c
+++ b/drivers/clk/clk-scmi-oem.c
@@ -39,12 +39,12 @@ scmi_clk_imx_set_spread_spectrum(struct clk_hw *hw,
 	u32 val;
 
 	/*
-	 * extConfigValue[7:0]   - spread percentage (%)
+	 * extConfigValue[7:0]   - spread percentage in tenths of a percent
 	 * extConfigValue[23:8]  - Modulation Frequency
 	 * extConfigValue[24]    - Enable/Disable
 	 * extConfigValue[31:25] - Reserved
 	 */
-	val = FIELD_PREP(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK, ss_conf->spread_bp / 10000);
+	val = FIELD_PREP(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK, ss_conf->spread_bp / 10);
 	val |= FIELD_PREP(SCMI_CLOCK_IMX_SS_MOD_FREQ_MASK, ss_conf->modfreq_hz);
 	if (ss_conf->method != CLK_SPREAD_NO)
 		val |= SCMI_CLOCK_IMX_SS_ENABLE_MASK;
-- 
2.43.0

