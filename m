Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984209;
	b=TYCTDFT29aROErMAGbnQkVNrlW60aQ4baTQD4/nwpRK2/ZFETAYoxkk4Z7LAwGpHyJFL
	 HAlcKU29imXlUIBxI0ztdsi5bYWvGRtWPegsvXaI8cUELAroDgJDKW4FZhon0VY6PnBl7
	 NwyNO+VmV2nhiq+TrmaAPhW74SeGMuaxDJZP4WTD8PfRwHt/6o7zUb+OMNfwpdRdNpFVb
	 cjg4kibqVaO9aAhrKKYNBDUEhEmqN2dsGwV9HbY2n0YYKmIaXEJJeUPYPR2KjGXs8G1Sb
	 L/iZR49fPKWpMZcfzee/Yex5d15MgOn+0zHfOMRjqbWwDCqOBfC0tJXSlzQM8pGfang==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984209;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AJ84lZil9KVbwjAv85JRNiAmLGtKJLsbirb+qbEuIdY=;
	b=tNvHOA5SSgSQO/WUfVCnuNEy82TJfHioRQlHedOlad+huZKWdkYBa1fU0nTjfGfSyX37
	 N3rjfxfgJrp7tXjjQspQSKIxTA34SJJ8kEnJMvEreYqY0eH5i3yTPpb+qvwDML/hkdJl1
	 euNstoo5ueZiY6XSD1XSwUNF7EgKpoU08Ad87OJhvQWvAq/oZtiyWLtjXPNVCQ+3dNh1Q
	 3cII5WU1hJjCOqs0br22GV9O+1LR79E+nZ8ZyRWGbPumu7rxvdh+gyuNC/X4SJbbCpxd3
	 I3qQMicGN4iBkbPw7hyZFKMdbSaYKsIphgtboMyQ765oFDb0stAqwAzWs0SRgTiANfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=FQMNOdhC;
	arc=none smtp.remote-ip=115.124.28.123
Received: from out28-123.mail.aliyun.com (out28-123.mail.aliyun.com [115.124.28.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F9E606A325;
	Fri, 11 Dec 2026 10:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F9E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=FQMNOdhC
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984204; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=AJ84lZil9KVbwjAv85JRNiAmLGtKJLsbirb+qbEuIdY=;
	b=FQMNOdhCpQ1oYc8u546XYQ4Mu4QOeyrro4QeOLXM60clTdj80AwET57Scla4CHh/5VAYZYrHQP0xaQMu1MFtyV9bHtclWG3/1pj9ARSqj8FvfRzznC4YVmCf/OtquhsSAS79U68BN94GE+Tc9hhI56TU85XhommtebYnI3F6Gdg=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.09466518|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.211707-0.00904368-0.77925;FP=11625262027392122055|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037026024;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kLY.w5j_1796984203;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLY.w5j_1796984203 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:16:43 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: sudeep.holla@arm.com
Cc: guozh23@xiaopeng.com,
	arm-scmi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Subject: [PATCH] firmware: arm_scmi: reject a clock description without rates
Date: Fri, 11 Dec 2026 18:16:43 +0800
Message-ID: <20261211101643.1859615-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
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

From: Liu Chao <liuc63@xiaopeng.com>

The supported rates of a clock are collected into an array that is sized
after the number of rates the firmware reports, and the first entry of
that array is read as the minimum rate.  A description that reports no
rate at all leaves an empty allocation, so the driver dereferences the
zero sized pointer it gets back while looking for the minimum.

Fail the rate description when no rate was returned.

Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/firmware/arm_scmi/clock.c | 3 +++
 1 file changed, 3 insertions(+)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires an SCMI platform firmware behind a mailbox transport; not exercised at runtime.
diff --git a/drivers/firmware/arm_scmi/clock.c b/drivers/firmware/arm_scmi/clock.c
index 0278705d809e..ad9272ae5570 100644
--- a/drivers/firmware/arm_scmi/clock.c
+++ b/drivers/firmware/arm_scmi/clock.c
@@ -622,6 +622,9 @@ scmi_clock_describe_rates_get(const struct scmi_protocol_handle *ph,
 	if (ret)
 		return ret;
 
+	if (!clkd->tot_rates)
+		return -EINVAL;
+
 	clkd->info.min_rate = clkd->r.rates[RATE_MIN];
 	if (!clkd->r.rate_discrete) {
 		clkd->info.max_rate = clkd->r.rates[RATE_MAX];
-- 
2.50.1

