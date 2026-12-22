Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907067;
	b=1iuzgat7p0Kl2mEpBKP1WrUhzi3/W5S7o6EQe2Lyn0+EPuTJNAvdMYiSTJDtMrL4YvpA
	 R4HRSdFoF8hbhmCsCKqiGjyYZEex/Qto7IRPfraGtmgRqCZTVTfPFspNeYiMo7CoDusum
	 uem+zBFuTuSVf9UpEAwznZXmGTUEAkkqA8aHLUB9ed2L5t5VcjnEt9rtTJfkEvzwPOQ1F
	 D2w3onQo3XDoDbsd0ooycoIlYjaicjz6Fvua3OIv2PPUjNW56L3Z1Nq2EM7qJwBqNnDjr
	 S+Dlk5uqwGzVUpXpLRQtkdBmlbKCtDoEjPQcmIaa/2Tk9dlVLnGSGMFVWPKOeQldSgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907067;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nw/78AyAZf0FThFeKfzwtP+YeSQI9wzRabq8pzZqq7I=;
	b=0EKV5yZlBUI9o/B6xoGMhw0qOxL0Plg2GudEY5uI/aD50jvKqR/nXlEHD/JwmX1UKq55
	 xYYy2R7r6JAjNzOVD8CrmfMSAWvbEM7BXgiHIRlal/YynBTI1lrERb2z5QlhRA7jbjLHk
	 /MzJc9UoCLo8w5P1ZnCbT3XHt7xcLq++5rs18HjF/BRcWuVjkHpjEEJo+zWcr7PyZvrgQ
	 By9j0D44chy5OExTJICXfhLQABrCiIWK4C+8PjJ3PdBehIwWYVdHz5/PE2+VTtqV7dz/v
	 6kTL3wLMYoO+nZOrs0rxwfZHikXXMYlyuwWkhkPNGCqv2FrLAIkRGK2SsSuFJo4gJqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=HVkVRBs6;
	arc=none smtp.remote-ip=115.124.28.124
Received: from out28-124.mail.aliyun.com (out28-124.mail.aliyun.com [115.124.28.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E24606A33D;
	Tue, 22 Dec 2026 02:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E24606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=HVkVRBs6
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797907057; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Nw/78AyAZf0FThFeKfzwtP+YeSQI9wzRabq8pzZqq7I=;
	b=HVkVRBs6aJOte741On+8gpyqD/qhC3ocSZHTXAVys70ASqJ+aLihAHPBy8IseFRB2cX8G7nz7g+KTX0usOHCXKF+D1xqoxCep9FYNBH3v7kGYqcUZ4I8YwBvjHT+lSynTyYoJ1FCLCvRntvQ5BBaE82E8tGOL4KCcdAOTpEB7H8=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07527691|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0134367-0.00270028-0.983863;FP=10954295898920324809|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kTKHY3J_1797907055;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kTKHY3J_1797907055 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 10:37:36 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: sudeep.holla@arm.com
Cc: cristian.marussi@arm.com,
	arm-scmi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	guozh23@xiaopeng.com
Subject: [PATCH v2] firmware: arm_scmi: check the number of update intervals of a sensor
Date: Tue, 22 Dec 2026 10:37:35 +0800
Message-ID: <20261222023735.299321-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101642.1859582-1-zhugl3@xiaopeng.com>
References: <20261211101642.1859582-1-zhugl3@xiaopeng.com>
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

The reply to the update intervals request carries a count of the
intervals it holds, and the driver walks that many entries of the reply
to fill the interval array of the sensor.  The count is taken from the
reply itself and is only limited by the number of intervals the sensor
announced, not by the length of the reply, so a reply with a count larger
than its payload makes the driver read past the data that came back.

Reject replies whose interval count does not fit into their payload.

Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/firmware/arm/scmi/sensors.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

v2: check that the reply holds the count before reading it, and express
the second check as a plain comparison of the reply length with the room
the intervals need (Cristian).  Rebased onto drivers/firmware/arm/scmi/.

Compiled in an arm64 allmodconfig build, zero warnings.  Exercised
with a userspace ASan replica of iter_intervals_update_state() and of the
iterator loop in __scmi_iterator_run(), with the bytes past rx_len poisoned:
a reply whose count names five intervals while rx_len holds three, and a
reply with rx_len of zero, both read past the payload on the current code
and are rejected here; a reply that fits exactly, a two-part reply and a
segmented triplet are still accepted.  Requires an SCMI platform firmware
behind a mailbox transport; not exercised at runtime.

diff --git a/drivers/firmware/arm/scmi/sensors.c b/drivers/firmware/arm/scmi/sensors.c
index 8cc78393c..3e3b07cf8 100644
--- a/drivers/firmware/arm/scmi/sensors.c
+++ b/drivers/firmware/arm/scmi/sensors.c
@@ -295,10 +295,21 @@ static int iter_intervals_update_state(struct scmi_iterator_state *st,
 	struct device *dev = ((struct scmi_sens_ipriv *)p)->dev;
 	const struct scmi_msg_resp_sensor_list_update_intervals *r = response;
 
+	/* The count below is used to walk the reply, so it has to fit */
+	if (st->rx_len < sizeof(*r))
+		return -EINVAL;
+
 	flags = le32_to_cpu(r->num_intervals_flags);
 	st->num_returned = NUM_INTERVALS_RETURNED(flags);
 	st->num_remaining = NUM_INTERVALS_REMAINING(flags);
 
+	if (st->rx_len < (sizeof(*r) +
+			  sizeof(r->intervals[0]) * st->num_returned)) {
+		dev_err(dev, "Sensor ID:%d advertises too many intervals\n",
+			s->id);
+		return -EINVAL;
+	}
+
 	/*
 	 * Max intervals is not declared previously anywhere so we
 	 * assume it's returned+remaining on first call.
-- 
2.43.0

