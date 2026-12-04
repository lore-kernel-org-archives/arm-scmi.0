Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382880;
	b=x3TnxDwUQ811/PS0ooumqDWRskzmKsRrZZhUJJ59EsNDVYRBQjeBOrT/j/oRtPgJSgm7
	 jCcuIxNKPmc6TJAprZ9TpQBRSxIY+rLozbzp6FCpH0YdjuNme+C5dfWNEjKRU1vQX6L/C
	 /uojDTHa1d4XjGKupaQC6CZoOkVy+FL/hqLLqDpoLIABEtSOpg8pVSQheKtOyeqr8M72+
	 2ztInlwat5UUpzs06Ha7bCwfQtsDZ8/qmNNk+P2zUbRf82RdyfzTEu1XL5HobsM0tveei
	 9QFXf+pBBPIJxHBcP2ySY9IqKrboF/qG9A2F50CquHOrmfOJxmUXj/JVZYAVkh9H3jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382880;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZtvyXIzs3R+Sxh+oNl57LoJAQzL7MT+snwMsFD96Tus=;
	b=gHrQthYF8BySOCEHUd3MYV+QaeMUG3OjeYEw4iItiqumMKGkBt+uINQSkImW0RGePeMk
	 iXTyDFnRi3MlzG2zIWGuPW9SjgD3KhOHnTu8mUCCmbtMrpSszcc0IpDXo0z709CSE+eA8
	 Hnzwu6TjOBaWEJmy0Yums/p7TZ4pyYQFuFexga30vcjcf/GRBUwjTEsPS8Ifv/76/m6OH
	 X1KtWW4kAKS+5rHHq/YmSI2SFeDUtiD06m17mDVg/E4ONQcpHY0/ZAt5HEZislWydAyiU
	 OQhkeku1lYJRAbalqqDejAWaoIWAP5X47DFt4K+P6gcsh5ipMBuBywFG7eEbXwi7GNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YXdDCZgT;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 797ED606A688;
	Fri,  4 Dec 2026 11:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 797ED606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YXdDCZgT
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 407301655;
	Fri,  4 Dec 2026 03:14:37 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 162533F99C;
	Fri,  4 Dec 2026 03:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796382880; bh=Arjlx6U3JV5MtC6H+GS3u+I224VAJEmvkJIMPS0XQaE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YXdDCZgTTMTJ+rUNbo1X6k7Nw5DAH1IO7Jnm9D6DvQu77xGfxTPcIxZ5L5AMk2EqH
	 +dNdEAHxhrfHip34Inlaj0qr9kvq88R7Zkdy7tvlItvLV39UM6P+hc/CMB05OeHS6e
	 KzMBJS5ngV1tIA3cJJl7JSaJWyBAn60IfDWln3Mo=
From: Philip Radford <philip.radford@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@arm.com,
	cristian.marussi@arm.com,
	Philip Radford <philip.radford@arm.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v1 1/1] firmware: arm_scmi: Lock powercap state updates
Date: Fri,  4 Dec 2026 11:14:28 +0000
Message-Id: <20261204111428.1004885-2-philip.radford@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204111428.1004885-1-philip.radford@arm.com>
References: <20261204111428.1004885-1-philip.radford@arm.com>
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

Add a per-domain mutex to prevent concurrent limit and enable writes
leaving the cached state out of sync during CAP_SET operations.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-1d52cced-b877-4a25-a7eb-fa3de15745f9
Fixes: 758cd5fc13b2 ("firmware: arm_scmi: Add Powercap protocol enable support")
Signed-off-by: Philip Radford <philip.radford@arm.com>
---
 drivers/firmware/arm_scmi/powercap.c | 37 +++++++++++++++++++++++++---
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/drivers/firmware/arm_scmi/powercap.c b/drivers/firmware/arm_scmi/powercap.c
index e6dd18c6a154..144e6435869a 100644
--- a/drivers/firmware/arm_scmi/powercap.c
+++ b/drivers/firmware/arm_scmi/powercap.c
@@ -10,6 +10,7 @@
 #include <linux/bitfield.h>
 #include <linux/io.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/scmi_protocol.h>
 
 #include <trace/events/scmi.h>
@@ -111,6 +112,8 @@ struct scmi_powercap_meas_changed_notify_payld {
 };
 
 struct scmi_powercap_state {
+	/* Lock protects enabled and last_pcap while changing a domain power cap */
+	struct mutex lock;
 	bool enabled;
 	u32 last_pcap;
 	bool meas_notif_enabled;
@@ -444,6 +447,7 @@ static int scmi_powercap_cap_set(const struct scmi_protocol_handle *ph,
 				 bool ignore_dresp)
 {
 	struct powercap_info *pi = ph->get_priv(ph);
+	int ret;
 
 	/*
 	 * Disallow zero as a possible explicitly requested powercap:
@@ -457,10 +461,18 @@ static int scmi_powercap_cap_set(const struct scmi_protocol_handle *ph,
 		if (!scmi_powercap_dom_info_get(ph, domain_id))
 			return -EINVAL;
 
+		mutex_lock(&pi->states[domain_id].lock);
+
 		if (!pi->states[domain_id].enabled) {
 			pi->states[domain_id].last_pcap = power_cap;
-			return 0;
+			ret = 0;
+		} else {
+			ret = __scmi_powercap_cap_set(ph, pi, domain_id, power_cap,
+						      ignore_dresp);
 		}
+
+		mutex_unlock(&pi->states[domain_id].lock);
+		return ret;
 	}
 
 	return __scmi_powercap_cap_set(ph, pi, domain_id,
@@ -644,13 +656,20 @@ static int scmi_powercap_cap_enable_set(const struct scmi_protocol_handle *ph,
 	if (!scmi_powercap_dom_info_get(ph, domain_id))
 		return -EINVAL;
 
-	if (enable == pi->states[domain_id].enabled)
+	mutex_lock(&pi->states[domain_id].lock);
+
+	if (enable == pi->states[domain_id].enabled) {
+		mutex_unlock(&pi->states[domain_id].lock);
 		return 0;
+	}
 
 	if (enable) {
 		/* Cannot enable with a zero powercap. */
-		if (!pi->states[domain_id].last_pcap)
+		if (!pi->states[domain_id].last_pcap) {
+			mutex_unlock(&pi->states[domain_id].lock);
 			return -EINVAL;
+		}
+
 
 		ret = __scmi_powercap_cap_set(ph, pi, domain_id,
 					      pi->states[domain_id].last_pcap,
@@ -659,8 +678,10 @@ static int scmi_powercap_cap_enable_set(const struct scmi_protocol_handle *ph,
 		ret = __scmi_powercap_cap_set(ph, pi, domain_id, 0, true);
 	}
 
-	if (ret)
+	if (ret) {
+		mutex_unlock(&pi->states[domain_id].lock);
 		return ret;
+	}
 
 	/*
 	 * Update our internal state to reflect final platform state: the SCMI
@@ -671,6 +692,8 @@ static int scmi_powercap_cap_enable_set(const struct scmi_protocol_handle *ph,
 	if (!ret)
 		pi->states[domain_id].enabled = !!power_cap;
 
+	mutex_unlock(&pi->states[domain_id].lock);
+
 	return ret;
 }
 
@@ -688,6 +711,8 @@ static int scmi_powercap_cap_enable_get(const struct scmi_protocol_handle *ph,
 	if (!scmi_powercap_dom_info_get(ph, domain_id))
 		return -EINVAL;
 
+	mutex_lock(&pi->states[domain_id].lock);
+
 	/*
 	 * Report always real platform state; platform could have ignored
 	 * a previous disable request. Default true on any error.
@@ -699,6 +724,8 @@ static int scmi_powercap_cap_enable_get(const struct scmi_protocol_handle *ph,
 	/* Update internal state with current real platform state */
 	pi->states[domain_id].enabled = *enable;
 
+	mutex_unlock(&pi->states[domain_id].lock);
+
 	return 0;
 }
 
@@ -1000,6 +1027,8 @@ scmi_powercap_protocol_init(const struct scmi_protocol_handle *ph)
 	 * formed and correlated by sane parent-child relationship (if any).
 	 */
 	for (domain = 0; domain < pinfo->num_domains; domain++) {
+		mutex_init(&pinfo->states[domain].lock);
+
 		ret = scmi_powercap_domain_attributes_get(ph, pinfo, domain);
 		if (ret)
 			return ret;
-- 
2.34.1

