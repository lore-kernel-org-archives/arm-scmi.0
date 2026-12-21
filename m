Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890332;
	b=ZBkYOwnIWk1FJ+haA1tj+bnJs/fn8XwpJjVGWv9kndIBWINJnCEReWm0zVoQ2I+FYHxV
	 ArIZ9oHGAPjAvuCZz/GPu7stDhiswQWI7sAHLqdwY8kMPDyCzK6cNGanFw13ryEtjPMYS
	 HukRtyxmcyHaBE0vbOYLtMU2nglps5yVgRoOJodSaemriH77scagBuoPEeWhnRKlNGehX
	 PTt3dt6OM5YfY62e+UVZ9w24lXOKPB5MDqPt/CSySmEVGHhZub/Fb/HuYyg9hfR4imDp9
	 Y3h7cm0hF0rk3Op3WZvI8oofO+ax8FOYo3hx5W/2ZUGYKn48AXe+UOWqfgHWymXdtHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890332;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oOuElDqqoVJ9uu3UV6Zuc+pvGJ1Bz1/7oRj/BB6CtKw=;
	b=nlHQqIZUcQawji8YntnYQxN5Vv3++Ho4gDIAu6fpodPlMsFWHGYrMInCf42RY30lP42p
	 Hf4fqvHmF0PbJfUxs+1PfQtCzTc7yYBB+flEaM0L8bbsPz7Hbwrb7hqEfoQrvZ4/GngN6
	 jM3JdGgJXgNkpYMlkNsclortrKKHM2/w+Qmbt1AQdXRXuUYPWMsOLz24TR0U9V9PrHtU0
	 Edh+ULR6QPaojPI5qS400OCBJ/YfG47yJzl3vQS0U9PqnlGYDnGgXwf+BGDV2xJ+Ur5DC
	 XpaQhunhqWq47d46UEs4ti+PchxnK+Org301kE4FD96YzHnqPpjy8JtTk38RoNh2OIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D6B606A330
	for <arm-scmi@vger.kernel.org>; Mon, 21 Dec 2026 21:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D6B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so52964f8f.2
        for <arm-scmi@vger.kernel.org>; Mon, 21 Dec 2026 13:58:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890331; x=1798495131;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oOuElDqqoVJ9uu3UV6Zuc+pvGJ1Bz1/7oRj/BB6CtKw=;
        b=a12REq3DbXwtrbI48EvV7063ktG3z+uILC5zppKSCHpf/+GEPBdwait1vxrxH3DVoD
         3snSsTV+CtQ3JSR8Mk2kcluPQ+ozmXNZ2rxYOfObxnky7oer1VbTmlk4e2DjWFYclDmB
         fNeMTjyVAbLTPZVecTDJ1LQmyof5Oa0RfFfgwhqxVCVVVtaW2AAn26KRn2DLdaulBPEP
         AEZhhfBJVkucEP47E2ONGfCJewFXCVyO+n/pb8sHuhKOrW1Xb6pIkF0vB+T7YkP3a3uU
         RDV2oNrO+a8/rFuqfuwg/xbdes9OVmKrryuEjZcCP/O/YJfpas3QcC3ihqFyXWpkVBac
         3ifw==
X-Gm-Message-State: AB4q+uEmECOZXkdBmAUOn9oEbXLYRP+ghqx1GAeCCq5nIuqpdVuCd2aO
	pNkS97jvKKnhZhKenY6rxOIn4x2XKoBT9upph6T4eSMBfxjlKRMMKmtu8hb9lg==
X-Gm-Gg: AZFdTZet7B4rXzWTQvuAeZN2vBH4MrBR4clnbTuzQxn8jzGKBOJ1QzcqHJ8ZCwb0zqm
	mce3lqUTsczgHwbGbHG8SFSzxuPmiM7GJg3TjD0ijqdLAHdmCrRjFE+BBPB1BTtXRDUajLJcXUk
	YnLhIz3MACQ+eO1R7qIOVkclgfl9w2jW3mQoV2szgtO0BvMBhybnJ+RS3cb/XrK5Oujqii+OpXw
	6kkCzOBV+1x25Nzo4xfy/ZaDiLz0u1cZL1ez6Feq2ZMG2R2aGFx4jlpw9AZPFy7ERxwqbOcuF16
	p7RJrIXQqfvJFhtgNCCP9dMd+kA5/yUqXBLoR5tcPcSiJAUJNEy+0KyW0+PEIfl+y+KdEWTWeWS
	y38gzqF9zYSkKZvkegGryUuezG/3kAUxcMpQAQeHpBSq0/r/oA7urtbt8yprDoqVj1GrhjilHjP
	cQ3rLGRdcS+DUyiN6pzISwNTYDERmCecdGxNXgVItWjk61z3TDznAdlzQevWuV+xeM9zYcNp7tW
	qCZlQINtWAsOPIogCRwm8OZPrVA7c79G7AKL+byfpl9zRrvGkeOgT7A52FU6FldKkO5E0sYV69N
	pJXHH869pAXY3+2Dkut/u85o8vIYpvLItV2JBC5LdlTotY49OT6UDHWOPG4th4hk5hGct+6llcx
	KoVwB8dU2e0K3Sz/y9P4ZQ9ybJ+dpBsVnNMp/U8w400SGBi4616R5D0GXUtzEX6XQRH0=
X-Received: by 2002:a05:600c:34d3:b0:4bd:c114:f2a6 with SMTP id 5b1f17b1804b1-4bdcf8cc1a8mr2209735e9.16.1797890330595;
        Mon, 21 Dec 2026 13:58:50 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm244292515e9.6.2026.12.21.13.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:58:50 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] firmware: arm: scmi: quirk: Read all clock rates on Amlogic
Date: Mon, 21 Dec 2026 21:58:48 +0000
Message-ID: <20261221215848.1182615-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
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

The kernel reads only the first rates of a clock and then the last one,
which should be the maximum. When asked for only the last rate, the
Amlogic T7 firmware returns a wrong one: 1704 MHz instead of 2208 MHz
for the CPU clocks. The CPUs are then limited to 1704 MHz.

Reading the full list returns the correct rates.

Fixes: 26d04d592a47 ("firmware: arm_scmi: Use bound iterators to minimize discovered rates")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---

Tested on the Khadas VIM4 (Amlogic T7), where the kernel log says:
SCMI Protocol v2.0 'AMLOGIC:' Firmware version 0x0

Maximum rate of the two CPU clocks, as seen by the kernel:
- before: 1704 MHz
- after: 2208 MHz

The full list has 15 rates, from 100 MHz to 2208 MHz, in ascending
order. 1704 MHz is the 11th one. With this patch the Cortex-A73 cores
run at 2204 MHz, measured with a cycle loop.

sparse reports errors for quirks.c. They are not new: sparse does not
support the __VA_OPT__ already used in that file.

 drivers/firmware/arm/scmi/clock.c  | 11 ++++++++++-
 drivers/firmware/arm/scmi/quirks.c |  2 ++
 drivers/firmware/arm/scmi/quirks.h |  1 +
 3 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/arm/scmi/clock.c b/drivers/firmware/arm/scmi/clock.c
index 08f0db58661a..273ed8d864b5 100644
--- a/drivers/firmware/arm/scmi/clock.c
+++ b/drivers/firmware/arm/scmi/clock.c
@@ -624,11 +624,17 @@ scmi_clock_describe_rates_get_lazy(const struct scmi_protocol_handle *ph,
 	return ret;
 }
 
+#define QUIRK_CLK_RATES_LAST_INDEX_WRONG	\
+({						\
+	lazy = false;				\
+})
+
 static int
 scmi_clock_describe_rates_get(const struct scmi_protocol_handle *ph,
 			      u32 clk_id, struct clock_info *cinfo)
 {
 	struct scmi_clock_desc *clkd = &cinfo->clkds[clk_id];
+	bool lazy = PROTOCOL_REV_MAJOR(ph->version) > 0x1;
 	int ret;
 
 	/*
@@ -636,7 +642,10 @@ scmi_clock_describe_rates_get(const struct scmi_protocol_handle *ph,
 	 * be discovered in ascending order, lazy enumeration cannot be use for
 	 * SCMI Clock v1.0 protocol.
 	 */
-	if (PROTOCOL_REV_MAJOR(ph->version) > 0x1)
+	SCMI_QUIRK(clock_rates_last_index_wrong,
+		   QUIRK_CLK_RATES_LAST_INDEX_WRONG);
+
+	if (lazy)
 		ret = scmi_clock_describe_rates_get_lazy(ph, clkd);
 	else
 		ret = scmi_clock_describe_rates_get_full(ph, clkd);
diff --git a/drivers/firmware/arm/scmi/quirks.c b/drivers/firmware/arm/scmi/quirks.c
index f07de6b9b7f4..bef79a014492 100644
--- a/drivers/firmware/arm/scmi/quirks.c
+++ b/drivers/firmware/arm/scmi/quirks.c
@@ -173,6 +173,7 @@ struct scmi_quirk {
 DEFINE_SCMI_QUIRK(clock_rates_triplet_out_of_spec, NULL, NULL, NULL);
 DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
 DEFINE_SCMI_QUIRK(clock_attributes_latency_missing, "AMLOGIC", NULL, "0x0");
+DEFINE_SCMI_QUIRK(clock_rates_last_index_wrong, "AMLOGIC", NULL, "0x0");
 
 /*
  * Quirks Pointers Array
@@ -184,6 +185,7 @@ static struct scmi_quirk *scmi_quirks_table[] = {
 	__DECLARE_SCMI_QUIRK_ENTRY(clock_rates_triplet_out_of_spec),
 	__DECLARE_SCMI_QUIRK_ENTRY(perf_level_get_fc_force),
 	__DECLARE_SCMI_QUIRK_ENTRY(clock_attributes_latency_missing),
+	__DECLARE_SCMI_QUIRK_ENTRY(clock_rates_last_index_wrong),
 	NULL
 };
 
diff --git a/drivers/firmware/arm/scmi/quirks.h b/drivers/firmware/arm/scmi/quirks.h
index 11b57ffb2d4d..bb08fdac4f5a 100644
--- a/drivers/firmware/arm/scmi/quirks.h
+++ b/drivers/firmware/arm/scmi/quirks.h
@@ -49,5 +49,6 @@ static inline void scmi_quirks_enable(struct device *dev, const char *vend,
 DECLARE_SCMI_QUIRK(clock_rates_triplet_out_of_spec);
 DECLARE_SCMI_QUIRK(perf_level_get_fc_force);
 DECLARE_SCMI_QUIRK(clock_attributes_latency_missing);
+DECLARE_SCMI_QUIRK(clock_rates_last_index_wrong);
 
 #endif /* _SCMI_QUIRKS_H */

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.56.1

