Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226884;
	b=sTtrKq05vVQAzsEFDBZf0f/dMmKJ9ifuJxjNd0UvXwa6vb5ZTrI4q9Z147M6hP4MPfTj
	 xA2AN8sD1wmqz2+WUAVbWb+DEfTHaLe/iIF3KwynjeaujTFqUo+uyKEzIsCNzsaY2O3Gv
	 /CM7ftPqH2YV7z7MgO9sY73QED40l7So1zoLvG9DI1S/JwlNKtRUdWKRE7eEY9sL3uaAL
	 Uux45etjcGtEm6GVrfu8Up4PxRqnu2bif8xR9Drwrf1ifgUeRzaa7bCLZnB0He12426QI
	 4ns+A1Bc7Gmm/mCkTJZt3qTHJ3SgR7CfIkEpGk5Y0de1XPl7GbHNHY3URisfKShkn2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ObyrYwPtKw3Fh7IaqDAbZjp8IOp2Bdg5ut31jTXVxv4=;
	b=PwBEYD76oaf9jQz2SpMn/pDsOAqR5oWbHNeWbVevNx4v7NXA/tF5Xx3SxmZy1PRdhJME
	 jQopYx2fZVXDm641dgWc5QUHza6LIo/ssW2ajYKuLu71lmZhoWqkeCF3t1CB5tEdOrMDa
	 782GQKLSXMEsqTyfr/ysFxzho8F1qtAhxdRFaHMG5H06bwGOqMr4neCPDyh1VXF6pG02C
	 YYbuKSvolRzPkq9H+ssQV7khKvuculuZPg4fsvsjSwQcgFyEm2cvg9erT8kNvk8b6VB2T
	 R7S+n6hRNEjhTplC/zXxdDlc4lsN+qupoN0kc5NDwXZmP2d2NeL8p0BAIU0fx2OUIlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=XKIhrUuW;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD50606A6A2
	for <arm-scmi@vger.kernel.org>; Wed,  2 Dec 2026 15:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD50606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=XKIhrUuW
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-498f5fa5103so7966032f8f.2
        for <arm-scmi@vger.kernel.org>; Wed, 02 Dec 2026 07:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796226882; x=1796831682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ObyrYwPtKw3Fh7IaqDAbZjp8IOp2Bdg5ut31jTXVxv4=;
        b=XKIhrUuWZSxFfZYu3JtHCykFrj9ncVfTweDOMoesJsMO8ONJu4wvyr7pImmml3ZO6E
         3jPpCwwn+kkpc2lVh+DS0/9loiG01rBgBL33JwlEMa3+ewuT8Svq1GZWArTTZmpeeThY
         4xp7TxBHU4HWnd5kJtrdAntQgC/Ujw6LxXLbc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226882; x=1796831682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ObyrYwPtKw3Fh7IaqDAbZjp8IOp2Bdg5ut31jTXVxv4=;
        b=wE3H5sSOEAwxSGst5M2rC70ZvE7W5jVFIA/xShwKxta11mtEO4rjTMsXryubKEDgyE
         dVFeSRRaZWUYXmn5L716aRNGJUjRCnIRZTVW29uTLR2muAiGxktjwFbKagKftpuxZLVd
         6JJgTZ6azWnAENRfYJRllPZVtnngeWtuQgf12cYQojNL/g+ntOhxtFImGS5oCh7tMcUY
         DxB48VvlBFvWooHJrBb9OBnBEx83NTp61zXcMry/OejSr3XO77NoSqIiPwY1uun1ooxb
         3K5mIWUIpN08ZZdvSVmQtXIfllTAJ/4yLTCvc7uhJrRwOsBlZe2VsItJkaOjswbbalHZ
         AaEg==
X-Forwarded-Encrypted: i=1; AL+hErEcz5gmuf1+xrfr4/Hbu9P85Qzpni/e2zsr6npBQ5T7BjxLcD6mFNQHvF3V1UVULgFGsZVfBPTW6Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9dyy8DS1GJRJLhsH80prYlJlM5CH4NEw63VjufFdNkOVME0/bG
	TK9Bnl7XfeWqpj6VOepWsCAWAj6t+XT9bKI8RpRpmBQFRRFxkORQiDCk9Rtv+K5vnmU=
X-Gm-Gg: AZFdTZdlrSJWfQTi90XMq0Hqq00LUeXj309iqoBLljJ2619s2wMkzA+0DFNz2HpcNwf
	TdwiN0UgU9vLfg+1tIl+juP8daVKAjdzlqt7hNb3d81fHIFjq+a4lVzKVzFlyluoCtaeLqTatrT
	Kqe5Kqaaen0guSy8uCoUWU7L7vvcY0JQGc/8e23VdXhJK/LEHwZn6wHRZixNvmPV0qtVJDcqU5v
	2xwiZuVIrKGJfIAgOAfIgg6ZGI9qJdn5uWhympGao80/fFhRgJoVGB12KBlOTAbTHLBwkXKrrhp
	6wsY6JhDojHoTIKOuJOsO9CGzTiDAHldPkqM1ktKU8by8qax7L5jAQ1vaOneqcDcrwTqT5PbHx5
	v+/tcX5Jpmrmu15c2j/5f9JeMd6TP8CCzBQdzM4Q0IFQad7ana3EtXX6IzHse0KN+lLnMx2n4/7
	BCK6NkF480xZ4Tb5Pntg52jBLDOpRYIytJdymA81zr1P+I4cOa/rxakftxacFuarnzdnmZdx/eB
	+0G2+pXj1OkLvjZT3phDDemPEEll+QE6wcmGYouCYD54g9wWQEz++D6fNnc9J572l9WzTCglypV
	4P40WMFW4wPsn7j9cB0Ikuf3rP/FvFuHHHg6p2ukP43hxr9QYun9hNklcqUeMbWHgONNnX3u/Ry
	ixDbvKyFNhQUwADMSbKu7
X-Received: by 2002:adf:e197:0:b0:4a4:14db:233b with SMTP id ffacd0b85a97d-4abb3678774mr70293307f8f.12.1796226882042;
        Wed, 02 Dec 2026 07:54:42 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm88736914f8f.55.2026.12.02.07.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:54:41 -0800 (PST)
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
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-clk@vger.kernel.org
Subject: [RESEND PATCH v15 2/2] clk: scmi: reject SSC configuration out of the OEM field range
Date: Wed,  2 Dec 2026 16:54:27 +0100
Message-ID: <20261202155430.918884-3-dario.binacchi@amarulasolutions.com>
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

The i.MX SCMI OEM extension stores the spread in an 8-bit field, in
tenths of a percent, and the modulation frequency in a 16-bit field.

FIELD_PREP() silently truncates values that do not fit in the target
field. Moreover, the conversion from permyriad to tenths of a percent
turns values below 10 permyriad into zero, which is then passed to the
firmware as no spread at all.

Reject these cases with a warning instead of silently programming a
configuration different from the requested one.

A request with no spread method disables SSC, so send a zeroed
configuration to the firmware in that case, without checking the
spread and the modulation frequency, which are meaningless then.

Reviewed-by: Peng Fan <peng.fan@nxp.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

(no changes since v14)

Changes in v14:
 - Send a zeroed configuration when no spread method is requested,
   instead of rejecting it, so that SSC can still be disabled.

Changes in v13:
 - New patch

 drivers/clk/clk-scmi-oem.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/clk-scmi-oem.c b/drivers/clk/clk-scmi-oem.c
index c1ebbdc6bbc5..29acd2923fd6 100644
--- a/drivers/clk/clk-scmi-oem.c
+++ b/drivers/clk/clk-scmi-oem.c
@@ -35,19 +35,38 @@ scmi_clk_imx_set_spread_spectrum(struct clk_hw *hw,
 				 const struct clk_spread_spectrum *ss_conf)
 {
 	struct scmi_clk *clk = to_scmi_clk(hw);
+	u32 spread_pm = ss_conf->spread_bp / 10;
 	int ret;
 	u32 val;
 
+	if (ss_conf->method == CLK_SPREAD_NO) {
+		val = 0;
+		goto oem_set;
+	}
+
 	/*
 	 * extConfigValue[7:0]   - spread percentage in tenths of a percent
 	 * extConfigValue[23:8]  - Modulation Frequency
 	 * extConfigValue[24]    - Enable/Disable
 	 * extConfigValue[31:25] - Reserved
 	 */
-	val = FIELD_PREP(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK, ss_conf->spread_bp / 10);
+	if (!spread_pm || spread_pm > FIELD_MAX(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK)) {
+		dev_warn(clk->dev, "%s: spread (%u permyriad) out of range\n",
+			 clk_hw_get_name(hw), ss_conf->spread_bp);
+		return -EINVAL;
+	}
+
+	if (ss_conf->modfreq_hz > FIELD_MAX(SCMI_CLOCK_IMX_SS_MOD_FREQ_MASK)) {
+		dev_warn(clk->dev, "%s: modulation frequency (%u Hz) out of range\n",
+			 clk_hw_get_name(hw), ss_conf->modfreq_hz);
+		return -EINVAL;
+	}
+
+	val = FIELD_PREP(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK, spread_pm);
 	val |= FIELD_PREP(SCMI_CLOCK_IMX_SS_MOD_FREQ_MASK, ss_conf->modfreq_hz);
-	if (ss_conf->method != CLK_SPREAD_NO)
-		val |= SCMI_CLOCK_IMX_SS_ENABLE_MASK;
+	val |= SCMI_CLOCK_IMX_SS_ENABLE_MASK;
+
+oem_set:
 	ret = scmi_proto_clk_ops->config_oem_set(clk->ph, clk->id,
 						 SCMI_CLOCK_CFG_IMX_SSC,
 						 val, false);
-- 
2.43.0

