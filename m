Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200613;
	b=hdhj7YJ80akwOBoeAILV2u+nljqQHdYZrO0TtwhUijwv+lOUZhaaRDLIjMPbqXcOwC0/
	 1X3uA76O+oqNEOUQFCJ9BROCHEdVKn+aICjzsIf16peVY2lYMWCDEpAs428H0d0ciaz6u
	 er0HFa/VPxKPgWBA6diJRyT4nKTCHOPWRuz/ntdOhqEqAwZ/9h40y/RyDIug7v9RwF1Ph
	 dn/0Yy7n0MxVs4RsgegJA0FSHnxllGaxJrm2vta+rVaihlIe63CUoCeVnpLa2gnJbaGrE
	 CxBPpC6jhORbCSkzz6gnnUe8pQkjIsDI+NOEL49TvrWBznlZpbHzNZ/0maFxWaawzjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200613;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hZ2ZL8EEf/M7qDCwmqDsCtVriy6ACbbQtqSvD2h4aU8=;
	b=rAw59ewFBbUAFlBGTFAxbqaOEoJlkJlSyYdXUOm8jRQRR87wCAYUmxlT5cznFvLNo9lt
	 +KWhj7U52fpEaaaNA94u8d2TowWFPIjbTJPHl+2syjFgJtoY/p7MbGSuI/84sSWf1IaJH
	 qyeWf/mL/zIhkre1UAfXP3JWEQHEIq4bVcjja+1FNfa2bW/cOn+n7UMfJQi5j4g49Ybhi
	 sTXa35FAhSUFuDMF7fzd0t8x38HvB5sP6ckwnWa1S/ypPYID+6hAbqvrgIvm9TAcGEgdl
	 n5DzW56mUHkkd0hB93zurcGW21mvMkl3pDNacRX6NKTiZYEz7Jjtbtkftu84GcX+K+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pTll7W3C;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CF78606A323;
	Wed,  2 Dec 2026 08:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF78606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pTll7W3C
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 421D31682;
	Wed,  2 Dec 2026 00:36:49 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B068D3F86F;
	Wed,  2 Dec 2026 00:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796200612; bh=mxcDXXpKyU7qVbpzDNLGD+9lX5Ieg66YpgH4nAkW0BE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pTll7W3CP2mGGMz8dSAxR4vKP9cQ/5ox42UXyEvu+F7Af2CDKVkbdy/Lt9Cdnrs4F
	 QKv4AaqoBwaFUlUYjkM21xJjUlC3fy+l1TqiBV+XOpHDJlq7E9sQHbVBc2OebYAcwV
	 j2Ldj2oygLQ6JZuI6ieCduWqtIFTNwCbB6ND8U2A=
From: Philip Radford <philip.radford@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@arm.com,
	cristian.marussi@arm.com,
	Philip Radford <philip.radford@arm.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v1 1/1] powercap: arm_scmi: Keep protocol ops private to each zone
Date: Wed,  2 Dec 2026 08:36:35 +0000
Message-Id: <20261202083635.619055-2-philip.radford@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202083635.619055-1-philip.radford@arm.com>
References: <20261202083635.619055-1-philip.radford@arm.com>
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

Store the SCMI powercap protocol ops pointer in each registered zone
instead of a global scope. This avoids corruption for any previous
zones' callbacks upon failure of a new zone being probed.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-060984a3-ef4a-4e64-96d3-91788c93c300
Fixes: b55eef5226b7 ("powercap: arm_scmi: Add SCMI Powercap based driver")
Signed-off-by: Philip Radford <philip.radford@arm.com>
---
 drivers/powercap/arm_scmi_powercap.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/powercap/arm_scmi_powercap.c b/drivers/powercap/arm_scmi_powercap.c
index 63a956cf8d2b..f4cab6e566d4 100644
--- a/drivers/powercap/arm_scmi_powercap.c
+++ b/drivers/powercap/arm_scmi_powercap.c
@@ -17,8 +17,6 @@
 #define to_scmi_powercap_zone(z)		\
 	container_of(z, struct scmi_powercap_zone, zone)
 
-static const struct scmi_powercap_proto_ops *powercap_ops;
-
 struct scmi_powercap_zone {
 	bool registered;
 	bool invalid;
@@ -26,6 +24,7 @@ struct scmi_powercap_zone {
 	struct device *dev;
 	struct scmi_protocol_handle *ph;
 	const struct scmi_powercap_info *info;
+	const struct scmi_powercap_proto_ops *ops;
 	struct scmi_powercap_zone *spzones;
 	struct powercap_zone zone;
 	struct list_head node;
@@ -62,7 +61,7 @@ static int scmi_powercap_get_power_uw(struct powercap_zone *pz,
 	if (!spz->info->powercap_monitoring)
 		return -EINVAL;
 
-	ret = powercap_ops->measurements_get(spz->ph, spz->info->id, &avg_power,
+	ret = spz->ops->measurements_get(spz->ph, spz->info->id, &avg_power,
 					     &pai);
 	if (ret)
 		return ret;
@@ -78,14 +77,14 @@ static int scmi_powercap_zone_enable_set(struct powercap_zone *pz, bool mode)
 {
 	struct scmi_powercap_zone *spz = to_scmi_powercap_zone(pz);
 
-	return powercap_ops->cap_enable_set(spz->ph, spz->info->id, mode);
+	return spz->ops->cap_enable_set(spz->ph, spz->info->id, mode);
 }
 
 static int scmi_powercap_zone_enable_get(struct powercap_zone *pz, bool *mode)
 {
 	struct scmi_powercap_zone *spz = to_scmi_powercap_zone(pz);
 
-	return powercap_ops->cap_enable_get(spz->ph, spz->info->id, mode);
+	return spz->ops->cap_enable_get(spz->ph, spz->info->id, mode);
 }
 
 static const struct powercap_zone_ops zone_ops = {
@@ -130,7 +129,7 @@ static int scmi_powercap_set_power_limit_uw(struct powercap_zone *pz, int cid,
 
 	scmi_powercap_normalize_cap(spz, power_uw, &norm_power);
 
-	return powercap_ops->cap_set(spz->ph, spz->info->id, norm_power, false);
+	return spz->ops->cap_set(spz->ph, spz->info->id, norm_power, false);
 }
 
 static int scmi_powercap_get_power_limit_uw(struct powercap_zone *pz, int cid,
@@ -140,7 +139,7 @@ static int scmi_powercap_get_power_limit_uw(struct powercap_zone *pz, int cid,
 	u32 power;
 	int ret;
 
-	ret = powercap_ops->cap_get(spz->ph, spz->info->id, &power);
+	ret = spz->ops->cap_get(spz->ph, spz->info->id, &power);
 	if (ret)
 		return ret;
 
@@ -179,7 +178,7 @@ static int scmi_powercap_set_time_window_us(struct powercap_zone *pz, int cid,
 
 	scmi_powercap_normalize_time(spz, time_window_us, &norm_pai);
 
-	return powercap_ops->pai_set(spz->ph, spz->info->id, norm_pai);
+	return spz->ops->pai_set(spz->ph, spz->info->id, norm_pai);
 }
 
 static int scmi_powercap_get_time_window_us(struct powercap_zone *pz, int cid,
@@ -189,7 +188,7 @@ static int scmi_powercap_get_time_window_us(struct powercap_zone *pz, int cid,
 	int ret;
 	u32 pai;
 
-	ret = powercap_ops->pai_get(spz->ph, spz->info->id, &pai);
+	ret = spz->ops->pai_get(spz->ph, spz->info->id, &pai);
 	if (ret)
 		return ret;
 
@@ -422,6 +421,7 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 	struct scmi_powercap_zone *spz;
 	struct scmi_protocol_handle *ph;
 	struct device *dev = &sdev->dev;
+	const struct scmi_powercap_proto_ops *powercap_ops;
 
 	if (!sdev->handle)
 		return -ENODEV;
@@ -466,6 +466,7 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 		spz->dev = dev;
 		spz->ph = ph;
 		spz->spzones = pr->spzones;
+		spz->ops = powercap_ops;
 		INIT_LIST_HEAD(&spz->node);
 		INIT_LIST_HEAD(&pr->registered_zones[i]);
 
-- 
2.34.1

