Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978678;
	b=DYPv4cz+DJQsO0f5n/RI1Gt3VKU6NsbBYXUva9FL7hGMDMJgIR+Uj+87NLOiygZ6LheX
	 eyRm5/1+xTzPQH5pVP9BcytcwyuQYEvMnhDV8UEU+9XaM9wsE9rfQsJTHfTuLarMih59Q
	 aBvn0giCkEeF8v0xwzPfxvf5GM0HN7SDbnKP/IjB9DG8d3gGfgw3T/FyEfkdP6R+J8dJd
	 6OziURhNrhh3a8wpHjmzgHU2o1/GPETYlaB38J/pDjgC9PRj4QJ6L0/FVYLVO7CFENeff
	 NFx8gPMu77r4PS0EAeGzCwMfURbWVkTwSNkUtEZljLJHSMD0sSaLnnw7FSW//6o1O2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978678;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=heIBFNoLstcAo4j9fbNagnO2jDIBY8/hgG0mGeMJ4X8=;
	b=VrIBzSHV42hAyG3AFha1txUTIIgBZWpjCR7CZQXUi4ElXNsNc3DVL3ZY+weFX1ClMb9z
	 lSE4jP8ALIqEjc6d9q8MqwigdU9nyAEzGO7GWhLvxD1HtpbqgCTc86ckFVncDm9ZiI6ZY
	 59605tMC8Nrd5Gb0pfgQ0IRbJX1O1KmASPJ+vbqEpedakLOhWhuwl/ma5pTlHndWRR3H3
	 dpEQewajCK9wLuFo0xhPB1TSu3+ttlfsKL8Gd6TkwcT/k/2WfQAZ03SZhxuTJkW47GcUJ
	 gf2hfM3nZn5CgBM5/+GAn2Fz8bJiv20/GVWKLl1nkacm/YMJcTyxh4s6LEqV64vrNGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MFOikbVR;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9545606A31C;
	Sun, 29 Nov 2026 18:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9545606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MFOikbVR
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 064EB1575;
	Sun, 29 Nov 2026 10:57:54 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EC2753F632;
	Sun, 29 Nov 2026 10:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1795978676; bh=Bf6+fdOyqE0CbTelRsQbe0CpeGzCKlbJIyk7EtDs0bg=;
	h=From:To:Cc:Subject:Date:From;
	b=MFOikbVRcrHt+td9GPjnkU570SDb+tOPG6QVlwQJX2UNwWHF+HJwnAQFfGNlHIzmd
	 xq/SAeASi3dEBx6/tDDkray4vZ+Sc5nOpwi+XsX4ih3AqdKigw6ARhSLKWBDvXZLX7
	 yjLOWuMeFOOsCIKoiKcFau85fZXHuUwROski0Lyc=
From: Cristian Marussi <cristian.marussi@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@kernel.org,
	philip.radford@arm.com,
	tanure@linux.com,
	Cristian Marussi <cristian.marussi@arm.com>
Subject: [RFC PATCH] firmware: arm_scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency
Date: Sun, 29 Nov 2026 18:57:38 +0000
Message-ID: <20261129185738.3640567-1-cristian.marussi@arm.com>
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

Allow for out-of-spec CLOCK_ATTRIBUTES replies with missing latency field.

Reported-by: Lucas Tanure <tanure@linux.com>
Closes: https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/
Signed-off-by: Cristian Marussi <cristian.marussi@arm.com>
---
RFC since it ahas to be tested on AMLOGC affected devices and maybe the quirk
matching rules updated.
---
 drivers/firmware/arm/scmi/clock.c  | 12 ++++++++++++
 drivers/firmware/arm/scmi/quirks.c |  2 ++
 drivers/firmware/arm/scmi/quirks.h |  1 +
 3 files changed, 15 insertions(+)

diff --git a/drivers/firmware/arm/scmi/clock.c b/drivers/firmware/arm/scmi/clock.c
index ed93970c3b87..d30da796fdf8 100644
--- a/drivers/firmware/arm/scmi/clock.c
+++ b/drivers/firmware/arm/scmi/clock.c
@@ -355,6 +355,14 @@ scmi_clock_get_permissions(const struct scmi_protocol_handle *ph, u32 clk_id,
 	return ret;
 }
 
+#define QUIRK_CLK_ATTRIBUTES_LATENCY_MISSING				 \
+({									 \
+	/* Ignore clock_enable_latency, always missing in the reply */	 \
+	if (PROTOCOL_REV_MAJOR(ph->version) >= 0x2)			 \
+		rx_size = offsetof(struct scmi_msg_resp_clock_attributes,\
+				   clock_enable_latency);		 \
+})
+
 static int scmi_clock_attributes_get(const struct scmi_protocol_handle *ph,
 				     u32 clk_id, struct clock_info *cinfo)
 {
@@ -368,6 +376,8 @@ static int scmi_clock_attributes_get(const struct scmi_protocol_handle *ph,
 	if (PROTOCOL_REV_MAJOR(ph->version) < 0x2)
 		rx_size -= sizeof(attr->clock_enable_latency);
 
+	SCMI_QUIRK(clock_attributes_latency_missing,
+		   QUIRK_CLK_ATTRIBUTES_LATENCY_MISSING);
 	ret = ph->xops->xfer_get_init(ph, CLOCK_ATTRIBUTES,
 				      sizeof(clk_id), rx_size, &t);
 	if (ret)
@@ -1014,6 +1024,8 @@ scmi_clock_config_get(const struct scmi_protocol_handle *ph, u32 clk_id,
 	if (PROTOCOL_REV_MAJOR(ph->version) < 0x2)
 		rx_size -= sizeof(resp->clock_enable_latency);
 
+	SCMI_QUIRK(clock_attributes_latency_missing,
+		   QUIRK_CLK_ATTRIBUTES_LATENCY_MISSING);
 	ret = ph->xops->xfer_get_init(ph, CLOCK_ATTRIBUTES,
 				      sizeof(clk_id), rx_size, &t);
 	if (ret)
diff --git a/drivers/firmware/arm/scmi/quirks.c b/drivers/firmware/arm/scmi/quirks.c
index 9ed5ce4feded..f07de6b9b7f4 100644
--- a/drivers/firmware/arm/scmi/quirks.c
+++ b/drivers/firmware/arm/scmi/quirks.c
@@ -172,6 +172,7 @@ struct scmi_quirk {
 /* Global Quirks Definitions */
 DEFINE_SCMI_QUIRK(clock_rates_triplet_out_of_spec, NULL, NULL, NULL);
 DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
+DEFINE_SCMI_QUIRK(clock_attributes_latency_missing, "AMLOGIC", NULL, "0x0");
 
 /*
  * Quirks Pointers Array
@@ -182,6 +183,7 @@ DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
 static struct scmi_quirk *scmi_quirks_table[] = {
 	__DECLARE_SCMI_QUIRK_ENTRY(clock_rates_triplet_out_of_spec),
 	__DECLARE_SCMI_QUIRK_ENTRY(perf_level_get_fc_force),
+	__DECLARE_SCMI_QUIRK_ENTRY(clock_attributes_latency_missing),
 	NULL
 };
 
diff --git a/drivers/firmware/arm/scmi/quirks.h b/drivers/firmware/arm/scmi/quirks.h
index d8ba60b95652..11b57ffb2d4d 100644
--- a/drivers/firmware/arm/scmi/quirks.h
+++ b/drivers/firmware/arm/scmi/quirks.h
@@ -48,5 +48,6 @@ static inline void scmi_quirks_enable(struct device *dev, const char *vend,
 /* Quirk delarations */
 DECLARE_SCMI_QUIRK(clock_rates_triplet_out_of_spec);
 DECLARE_SCMI_QUIRK(perf_level_get_fc_force);
+DECLARE_SCMI_QUIRK(clock_attributes_latency_missing);
 
 #endif /* _SCMI_QUIRKS_H */
-- 
2.54.0

