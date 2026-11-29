Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981079;
	b=VjTJCRVCZaKNhuf6+RBmkxX2OjWay0e0ub5WLMNjpaLVbOhuVxXwHNwuDhwQIQ2zBnC6
	 yCD2wxYpBDgywCWRz+OutKDYNpjQq6YuosPsEvI/48+zqFOqcvMeR7XZQPUH/6DWzX7Rn
	 f7Ds1g7yem0yO3dmi+AnOMyx6bYLleqxMyQpe83diSdrAlumFSV83hb+ATe1NldgWnbL2
	 Ze1IrJvsaz/HBvb977CCNmT7ZhlyBRCgyzsGysP5XTBsZD2047SBnDk1olt94oAv/+XEB
	 RXvQOszwFX+oLKT6jFIwqyYc7Rutu+02EtR3lwbVk8rLwQK55UsNOm/SJIxPf3b5x5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981079;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mPZ2Ha1AWvl9g4pHPh/vvjbx+gDIzd6ahTB0Vz/Tvso=;
	b=ek2v5yRZYOMBARsnov9SAYTZBUQIZJgZxtme9Gt+fU39eSQNzTHxMft0zjeCB0BCcL1F
	 4uNEdXhUwLhMDUW66+IQjo3lRJL/JmiA8GjxHsAwmXoiYXzDe3YFh79KrAYbE4s8wS128
	 FoXIpHs68osVbpfFBV5J7cEgv1AwYe9r/qrIL80M4H0CQeFp0X3EbysWfRWlOycDVgwhk
	 xneMCIJIk9R2Tksv1Ksat5ZYtY3hNr6dyiODwuOnZtX4t6dxc3YHmrvlR5bVPCyawhVKu
	 p1tl7xZNu4wKZJNqPYnBlufLWA/atbQa+TWKw+jthtOUDX9qd3P5mvc0su955K2WE5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tDcOMzuk;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4D53606A31C;
	Sun, 29 Nov 2026 19:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D53606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tDcOMzuk
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 13FD11575;
	Sun, 29 Nov 2026 11:37:55 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0D2E63F86F;
	Sun, 29 Nov 2026 11:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1795981077; bh=zc+NZIEkcSQl49HE9Tzk/R/R12aJv0sv+qhF2M0R8dc=;
	h=From:To:Cc:Subject:Date:From;
	b=tDcOMzukv1NMkthhQdajrSaLHaYZVcjB1RSTItfwDdZ9GDhoM9XXmYx6aZIHE39YU
	 ypQ1pDG8neb4sCqnbWI8ddlLiTnFKggdsQP7u3mzLFOs03eNF6JreUCZPuzqU1/hLX
	 Dtwbn+u1y32rn7L7KGTJiHxbcqVSrNf3hvGqCy1A=
From: Cristian Marussi <cristian.marussi@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@kernel.org,
	philip.radford@arm.com,
	tanure@linux.com,
	Cristian Marussi <cristian.marussi@arm.com>
Subject: [RFC PATCH v2] firmware: arm_scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency
Date: Sun, 29 Nov 2026 19:37:02 +0000
Message-ID: <20261129193702.3730319-1-cristian.marussi@arm.com>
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

v1 --> v2
 - also access to the field MUST not be attempted, as reported by Sashiko
---
 drivers/firmware/arm/scmi/clock.c  | 20 ++++++++++++++++++++
 drivers/firmware/arm/scmi/quirks.c |  2 ++
 drivers/firmware/arm/scmi/quirks.h |  1 +
 3 files changed, 23 insertions(+)

diff --git a/drivers/firmware/arm/scmi/clock.c b/drivers/firmware/arm/scmi/clock.c
index ed93970c3b87..08f0db58661a 100644
--- a/drivers/firmware/arm/scmi/clock.c
+++ b/drivers/firmware/arm/scmi/clock.c
@@ -355,6 +355,19 @@ scmi_clock_get_permissions(const struct scmi_protocol_handle *ph, u32 clk_id,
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
+#define QUIRK_CLK_ATTRIBUTES_LATENCY_IGNORED	\
+({						\
+	clk->enable_latency = U32_MAX;		\
+})
+
 static int scmi_clock_attributes_get(const struct scmi_protocol_handle *ph,
 				     u32 clk_id, struct clock_info *cinfo)
 {
@@ -368,6 +381,8 @@ static int scmi_clock_attributes_get(const struct scmi_protocol_handle *ph,
 	if (PROTOCOL_REV_MAJOR(ph->version) < 0x2)
 		rx_size -= sizeof(attr->clock_enable_latency);
 
+	SCMI_QUIRK(clock_attributes_latency_missing,
+		   QUIRK_CLK_ATTRIBUTES_LATENCY_MISSING);
 	ret = ph->xops->xfer_get_init(ph, CLOCK_ATTRIBUTES,
 				      sizeof(clk_id), rx_size, &t);
 	if (ret)
@@ -386,6 +401,9 @@ static int scmi_clock_attributes_get(const struct scmi_protocol_handle *ph,
 		if (PROTOCOL_REV_MAJOR(ph->version) >= 0x2)
 			latency = le32_to_cpu(attr->clock_enable_latency);
 		clk->enable_latency = latency ? : U32_MAX;
+
+		SCMI_QUIRK(clock_attributes_latency_missing,
+			   QUIRK_CLK_ATTRIBUTES_LATENCY_IGNORED);
 	}
 
 	ph->xops->xfer_put(ph, t);
@@ -1014,6 +1032,8 @@ scmi_clock_config_get(const struct scmi_protocol_handle *ph, u32 clk_id,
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

