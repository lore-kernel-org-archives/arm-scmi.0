Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844076;
	b=zhTpTJPyHz4YuqBCdzPx0LuhbJnTGqI1oMI5qhiQCvwADTyTm7dJ0DAerqFB62hZhvxk
	 POMd1gvOCLut7iBTwCudnWVB2f7fi6ylxxlSlt9rKEuPI+ObDwtEFGYySK6gfgYizzNrd
	 BLxOHLuuF6gx9fSYPFpOkSEKTqWLHS03Ukgm98qEubkDjmixJI9beteQWCq1j7zRFGznh
	 iDTlZ5y1cjyok/t4avQREdNri8w06u5EyRu9SDAnM41/o3icWXeGA/+0BGHGp5a/sk+vR
	 SfkZIONj/wh/2gRNGzIn/KSpSiGlUaF0FLI6lhbW+n4eW5fpvjlDzBIMxnTh6fNT5Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zI9g17loengOn3z+P+ZTrgeodajEyHUCLbSJC4jcITo=;
	b=qwcqud3wprFsZzyvNX+6QWpPRpC8vz8t+BP/QyCC7CMv5G77sxKUP/1gPk3dA/L1J6oG
	 WnM68t628Sd8QQDWpF7ObHQf2QGQijrQ3DdH8903m+xDhi24Lz9YvKaCx1G0uaAMYtR5i
	 FFGkVwrvlo/INgyfzVqVkcUKpEHTp6LVT6mqUqHdGtrMyJ/keKWXchV4U6/kDVKeJFjf6
	 vHKLp9l29s4PP5Aynn9ulDvXh7KGSNhSD8v5DmFDPYFJfETJMYKqXCW0c45M23icOlltL
	 3n6HuCrlI6kQrtU0VeF37iAtQNCNwj2vwHehC71BqaLjF/DH4V/wlUUVuE6hZsnIUnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXwJbyT7;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D43E4606A31D
	for <arm-scmi@vger.kernel.org>; Wed,  9 Dec 2026 19:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D43E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wXwJbyT7
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67df3b1ca06so1637931d50.2
        for <arm-scmi@vger.kernel.org>; Wed, 09 Dec 2026 11:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844075; x=1797448875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zI9g17loengOn3z+P+ZTrgeodajEyHUCLbSJC4jcITo=;
        b=wXwJbyT7t8Dq49rQiEYqobnsfb5k011096rA/0B0wxTNWHgJRBkT9ZPWcaG01EtJLJ
         GrpOOtTlNUdxNznCBjqtDT673ETcjDOIra996LkIZPhj/NXXvJxxuieHhcgkrReMdVRI
         PDyVqXUiz1PGMSJZM6YRmgX/SWSE3Zdwwmubm5UkqsO8JMNVUSSUGrDuQlHObMvfAx4+
         qb6w8C/drAbutFjoYq5L1mHQH9YGLU7bTWhRAhn3OeFVpChKGH1Cj1l2NhScNL14oHVw
         1xU1pUn0zykbrPkWoXc8+zR16mC/uFY2uMWS0TyE9Wcz+BXuTa37LCmR91EjwpVvy29/
         iobg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844075; x=1797448875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zI9g17loengOn3z+P+ZTrgeodajEyHUCLbSJC4jcITo=;
        b=RFPWwUWSxH0gbrctQK2fQ2PH+EPeRhcmqUnx00W3ejWnL9uj/pCQorUWwbt9WYeWPk
         vAfoJ/Vq0erNyB8aspodVR7SLkDZy9lmZHpiPjUjaRLseDFTgC4SBiZUQ725V5xjkmPx
         RuRCIA8NSUKz0iRG8wyJlaFeT7BdBX8HTGJMaIbf6xPmjGtaW5z4+VKi/1Pk0v7KvlkL
         vjPel4yu8im1PNU3eoc7jRkSNv05Esd1XondIjCerwmTgPxHO+Ix9I+pPGURY5Qyc00S
         jppAPPhX5Ux6h82W+VuIlkb9j1ZaCsdOitSPP7O3QJa4vT9Rcy5PlS0c47Wyk4FWXm39
         SvZQ==
X-Forwarded-Encrypted: i=1; AL+hErE+rc9ff/FvIqt3JygEk4NhJHokybtyaVMZpvBOEtyjZOs9/JR+J2sy/vXd1t7ZItlGXbSvPQMdmQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/asgKAVzkP+SyMeM6FOT1FBo1/eDiUO2OO2OvUN70wF/1Ahzb1
	wbYs4M4+6nODGgLeK/J2B63DmawW0jLo/QG+K+5+oHhqUIizQ04XNYzh
X-Gm-Gg: AZFdTZdBGnaEV60q4hdHQXKq9rzkPcr87S06awrFundMtC5tyZ1fCqzWwbK9sau30gz
	Ac63GGa57mLQSawvbirBPoiZMV6DCZGwqcgI+TzbZeIB17zdiJ2Jtn9baf/ag8xDxbPzKv+f5bN
	ow6Of/01T+Zui98iGZG5FM5csoIt79EZ1g0J1uiwyslnDteCOwQ679DMbnOLqoWuuC/APav0wDP
	SF8vVCVHoMC+fDBJe/HRogxyowi6IjyusJ8ah6eLwcY9gVrOq5/lNaqOq9+cET7ZCX9EAYGI0La
	0IVr0vYdg2Qvt/Ir01k5Sll9SsgOQnQimH7XB+gueIGm3fvumN4ekN9/sEeOL6zw+vDL7Vg8SY3
	HcfXrWZ3lxcEnVejIRwVzarU9R6uUPFBAEopiCkZlcyig8TsHqZsPrS8se4HOEyMI4QvyRDpv8E
	zn/R28GiYkowh5t2fxrw4naL2uEuZgDcpnYw/hMQ42zyBQc8r8uyfihcGwhi1yakKuszbps8xNg
	Z+E27Mmrfn/i3QLUOQd5EZG5giiceqJ3+3KWuomKYRYpVbJZvEwVu6ojK9IWDIcMF7g83kr3OHp
	b3OQ14T7B1nGMRZJ/LusqWjiEXKYZnYhX4oDt2JDlFH/zSPwQFODPN9X4uE32JKxIYAdLidSBzt
	7hOnkFt7+BphtDO0E08InEWP8HBLHjeEuI9ydYVkKCaN7phOZN6mbTHi6kJ8=
X-Received: by 2002:a05:690e:1488:b0:67d:e75f:123e with SMTP id 956f58d0204a3-6802db2be03mr2064768d50.62.1796844074840;
        Wed, 09 Dec 2026 11:21:14 -0800 (PST)
Received: from zeppelin-x.sky.internal (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6d12sm1714419d50.4.2026.12.09.11.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:21:14 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH RFC] firmware: arm_scmi: quirk: Rate limit PERF_LEVEL_SET fast channel writes on X1E80100
Date: Wed,  9 Dec 2026 14:21:11 -0500
Message-ID: <20261209192111.17791-1-felipe.infante.de.castro@gmail.com>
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

On X1E80100 the firmware drops a PERF_LEVEL_SET written to the fast
channel shortly after the previous one for the same domain. The domain
then stays at the level of the earlier request, and since the governor's
request has not changed nothing is written again until it does. A cluster
asked for its highest OPP can stay at the lowest one (710400 kHz) for the
whole of a steady load.

The firmware reports no rate limit for the performance domains or their
fast channels, so scmi-cpufreq sets no transition delay and schedutil
runs with a rate limit of 45us.

Measured on a Microsoft Surface Laptop 7 15" with a pinned probe and a
trace of scmi_fc_call: of the samples whose last two level requests were
less than 500us apart, about one in five ran at the lowest OPP although
the last request was for the highest; at 500 to 1000us it was 2%, and
above that 2 in 974. With schedutil's rate limit raised by hand, 35 of
1502 samples were affected at 45us, 1 of 1542 at 500us and 0 of 1322 at
1000us.

Give the PERF_LEVEL_SET fast channel a rate limit of 1000us when the
firmware reports none, so that scmi-cpufreq passes it on as the
transition delay. A firmware that starts to report a limit keeps its own
value.

The measurements were taken, and the patch and this message written,
with an AI coding assistant (Claude Fable 5.2).

Link: https://lore.kernel.org/r/20261208040333.303678-1-felipe.infante.de.castro@gmail.com
Signed-off-by: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
---

Notes:
    RFC because the value and the scope are guesses from one machine:
    
     - 1000us is the smallest value I tried that lost no request (500us
       still lost 1 in 1542). Qualcomm may know the real minimum interval.
     - The match is limited to "qcom,x1e80100" because that is the only
       platform I could measure. X1P42100 and others may need it too.
    
    Tested on a Microsoft Surface Laptop 7 15" (X1E80100) with this change on
    a 7.3.6 distribution kernel: the quirk is reported as enabled at boot,
    schedutil's rate_limit_us reads 1000 on all three policies with nothing
    set from userspace, and still does after CPUs 8-11 are taken offline and
    online. A pinned probe in two 60 second passes found 0 of 2029 samples
    running at the lowest OPP while a frequency above 1.5 GHz was reported;
    the same probe found 35 of 1502 on the unpatched kernel.
    
    On next-20261209 it is compile-tested only (arm64 defconfig, W=1, with
    and without CONFIG_ARM_SCMI_QUIRKS); I have not booted linux-next on this
    laptop.

 drivers/firmware/arm/scmi/perf.c   | 19 +++++++++++++++++++
 drivers/firmware/arm/scmi/quirks.c |  3 +++
 drivers/firmware/arm/scmi/quirks.h |  1 +
 3 files changed, 23 insertions(+)

diff --git a/drivers/firmware/arm/scmi/perf.c b/drivers/firmware/arm/scmi/perf.c
index 5d8b87573..150bc0865 100644
--- a/drivers/firmware/arm/scmi/perf.c
+++ b/drivers/firmware/arm/scmi/perf.c
@@ -23,6 +23,7 @@
 
 #include "protocols.h"
 #include "notify.h"
+#include "quirks.h"
 
 /* Updated only after ALL the mandatory features for that version are merged */
 #define SCMI_PROTOCOL_SUPPORTED_VERSION		0x40000
@@ -825,6 +826,21 @@ static int scmi_perf_level_limits_notify(const struct scmi_protocol_handle *ph,
 	return ret;
 }
 
+/*
+ * The firmware drops a PERF_LEVEL_SET written to the fast channel shortly
+ * after the previous one, and reports no rate limit for the channel. Requests
+ * less than 500us apart were lost in about one case in five, none at 1000us.
+ */
+#define QUIRK_PERF_LEVEL_SET_FC_RATE_LIMIT_US	1000
+
+#define QUIRK_PERF_LEVEL_SET_FC_RATE_LIMIT				\
+	({								\
+		if (fc[PERF_FC_LEVEL].set_addr &&			\
+		    !fc[PERF_FC_LEVEL].rate_limit)			\
+			fc[PERF_FC_LEVEL].rate_limit =			\
+				QUIRK_PERF_LEVEL_SET_FC_RATE_LIMIT_US;	\
+	})
+
 static void scmi_perf_domain_init_fc(const struct scmi_protocol_handle *ph,
 				     struct perf_dom_info *dom)
 {
@@ -851,6 +867,9 @@ static void scmi_perf_domain_init_fc(const struct scmi_protocol_handle *ph,
 					   &fc[PERF_FC_LEVEL].set_db,
 					   &fc[PERF_FC_LEVEL].rate_limit);
 
+	SCMI_QUIRK(perf_level_set_fc_rate_limit,
+		   QUIRK_PERF_LEVEL_SET_FC_RATE_LIMIT);
+
 	if (dom->set_limits)
 		ph->hops->fastchannel_init(ph, PERF_DESCRIBE_FASTCHANNEL,
 					   PERF_LIMITS_SET, 8, dom->id,
diff --git a/drivers/firmware/arm/scmi/quirks.c b/drivers/firmware/arm/scmi/quirks.c
index f07de6b9b..567c09460 100644
--- a/drivers/firmware/arm/scmi/quirks.c
+++ b/drivers/firmware/arm/scmi/quirks.c
@@ -173,6 +173,8 @@ struct scmi_quirk {
 DEFINE_SCMI_QUIRK(clock_rates_triplet_out_of_spec, NULL, NULL, NULL);
 DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
 DEFINE_SCMI_QUIRK(clock_attributes_latency_missing, "AMLOGIC", NULL, "0x0");
+DEFINE_SCMI_QUIRK(perf_level_set_fc_rate_limit, "Qualcomm", NULL, "0x20000-",
+		  "qcom,x1e80100");
 
 /*
  * Quirks Pointers Array
@@ -184,6 +186,7 @@ static struct scmi_quirk *scmi_quirks_table[] = {
 	__DECLARE_SCMI_QUIRK_ENTRY(clock_rates_triplet_out_of_spec),
 	__DECLARE_SCMI_QUIRK_ENTRY(perf_level_get_fc_force),
 	__DECLARE_SCMI_QUIRK_ENTRY(clock_attributes_latency_missing),
+	__DECLARE_SCMI_QUIRK_ENTRY(perf_level_set_fc_rate_limit),
 	NULL
 };
 
diff --git a/drivers/firmware/arm/scmi/quirks.h b/drivers/firmware/arm/scmi/quirks.h
index 11b57ffb2..ba6e36fe6 100644
--- a/drivers/firmware/arm/scmi/quirks.h
+++ b/drivers/firmware/arm/scmi/quirks.h
@@ -49,5 +49,6 @@ static inline void scmi_quirks_enable(struct device *dev, const char *vend,
 DECLARE_SCMI_QUIRK(clock_rates_triplet_out_of_spec);
 DECLARE_SCMI_QUIRK(perf_level_get_fc_force);
 DECLARE_SCMI_QUIRK(clock_attributes_latency_missing);
+DECLARE_SCMI_QUIRK(perf_level_set_fc_rate_limit);
 
 #endif /* _SCMI_QUIRKS_H */

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
-- 
2.56.1

