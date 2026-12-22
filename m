Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949145;
	b=P3WCrRPDRpcFpQs41tNxfprZwe2DPeEfy6Vqzf63rajN90I5HpneGE70FUBTgL4W7yrA
	 enrkChQtXxT5q1fI62RR+ciAwh6JOXwhc9Udo/dXjZnvdAyq1HVd3zjKQwve4mMDsUCHD
	 LvxHjpM+XWE7cj2pd0uWFUgDgYdl/4GmnB+JMmU4+zhSW3GF35voWDRPpBV/24CJu41UU
	 CEY8jJO8YK8lkwLu7Xl2S85qsxbyQZ/p2ygOdgoinAVjKLY9H1G5HSLdDCcJ2h/umHBVN
	 XtH96ICj/8wT8EMneaDk3D92AFN62N9zm+patALdMGr3AVedmKpQL5EO+dKofzf4rPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949145;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ukgPhj3C2tMZOfzB82pEVWrci7TEdRid/BzSodYR/n0=;
	b=3Q0v1xbC5EcX+e89ucZRFDg8dl6nWZPaM9IBbh1YnmlL+vmfNQB+ar4WdO/2bNl7Xe4m
	 hHiFC/7GboPsB6I0gG9kI+dXxN8hYGI5qqmrGJBAlt42dIQfTD7Lgc6WPkqY3DXjRW4bj
	 84rSA/LBPAe34sVUFMbLsIglr47+Rq74R8vJtFVpi8Jh3hMk6NIu7Rog27JoCDsj5OvfF
	 sDuMlg2ppf/fOmyE31Aazo+dH9JFb/um1/mI3dBn/g1vRBlM3ZFoC7neqf/7J9EGL5Nwg
	 HaryYvF+ZT6Gs9cnlpxZyeDqq6B7aPm7c3iKDFALKX/P9D+h0we3L3mLyzKIJcIbyAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dGF3sHsS;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09F41606A31A;
	Tue, 22 Dec 2026 14:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dGF3sHsS
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5AE5E152B;
	Tue, 22 Dec 2026 06:19:00 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 364053F628;
	Tue, 22 Dec 2026 06:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797949143; bh=VcxiOksb8rpeMTTNVor9HeSnENeYDYFkBVVvSXTb+Bc=;
	h=From:To:Cc:Subject:Date:From;
	b=dGF3sHsSui8JT+yKs8Buuh8N2iMQwW4yCBrVJx7mlkH3tp7N4mmPeChquPPrj1695
	 sGHKE9dpYu7AgITHbCD3t9AAGig4Q3L9h3dJER+6L8pdUdmdFXMiE0f70vQRKFS2UJ
	 k//+MfKco4xxUjmM7ynuYXQNS8jlpHokVvGviGtA=
From: Cristian Marussi <cristian.marussi@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@kernel.org,
	philip.radford@arm.com,
	Cristian Marussi <cristian.marussi@arm.com>,
	Liu Weibin <liuwb@xiaopeng.com>
Subject: [PATCH] firmware: arm_scmi: Check reported parent IDs are plausible
Date: Tue, 22 Dec 2026 14:18:44 +0000
Message-ID: <20261222141844.1440799-1-cristian.marussi@arm.com>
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

Add a check to verify that the reported parent IDs are within the set
of plausible clock IDs indexes.

Fixes: 77bbfe607b1d3 ("firmware: arm_scmi: Add support for clock parents")
Reported-by: Liu Weibin <liuwb@xiaopeng.com>
Signed-off-by: Cristian Marussi <cristian.marussi@arm.com>
---
Based on sudeep/for-next/arm_fw/updates [1]:

	commit 26bb8934b09e ("firmware: arm: scmi: Skip ACPI protocols absent from _DSD")

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/sudeep.holla/linux.git/log/?h=for-next/arm_fw/updates
---
 drivers/firmware/arm/scmi/clock.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/firmware/arm/scmi/clock.c b/drivers/firmware/arm/scmi/clock.c
index fdeb3aa32981..7f1dd56a34bb 100644
--- a/drivers/firmware/arm/scmi/clock.c
+++ b/drivers/firmware/arm/scmi/clock.c
@@ -238,6 +238,7 @@ scmi_clock_protocol_attributes_get(const struct scmi_protocol_handle *ph,
 }
 
 struct scmi_clk_ipriv {
+	struct clock_info *cinfo;
 	struct device *dev;
 	struct scmi_clock_desc *clkd;
 };
@@ -290,10 +291,15 @@ static int iter_clk_possible_parents_process_response(const struct scmi_protocol
 						      void *priv)
 {
 	const struct scmi_msg_resp_clock_possible_parents *r = response;
+	u32 parent = le32_to_cpu(r->possible_parents[st->loop_idx]);
 	struct scmi_clk_ipriv *p = priv;
 
-	p->clkd->info.parents[st->desc_index + st->loop_idx] =
-		le32_to_cpu(r->possible_parents[st->loop_idx]);
+	if (parent >= p->cinfo->num_clocks) {
+		dev_err(p->dev, "Discovered out of range parent with ID %u\n", parent);
+		return -EPROTO;
+	}
+
+	p->clkd->info.parents[st->desc_index + st->loop_idx] = parent;
 
 	/* Count only effectively discovered parents */
 	p->clkd->info.num_parents++;
@@ -313,6 +319,7 @@ static int scmi_clock_possible_parents(const struct scmi_protocol_handle *ph,
 	struct scmi_clk_ipriv ppriv = {
 		.clkd = clkd,
 		.dev = ph->dev,
+		.cinfo = cinfo,
 	};
 	void *iter;
 
-- 
2.54.0

