Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984212;
	b=LKiqSdxf/aLPIJpMnl6ayQ9FlMqkVEY9ArhQ0PaYDPpWkykMP+t1y5J1xDp503J/tyfa
	 31vQC/KKkfmc6nkRRN/s10Mhd7ujvJOwbFdNDbQFbaXqXRWW7/tKCEqN4G0JQRd/fks/C
	 ftTAQzHSTRYvYkhAFQ4AhCrNpkgb9SkLjtOhKg2NhnaDtmkHu5FXZeFI37lFX0/ZI96KM
	 UAxb1WKRxG9AMAZ0pV40iBUnDT7j/B3fIyjaDlCL8VwtGVDbI0Q0SKaZmvuXPXFOo5epx
	 dd0T0zWAkBd5K18JoBA+xVjjNar94LJMZG6B/OTBWU6A9ZSkwxdFf4C9eJr3+ZCxA7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984212;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FbrZ2aL1QErZMhE8ZDDa/HEzH1NTgeSoIa7DC9tScFM=;
	b=IIWCLL2XfRvO1k7OVJYXh+9OFHyVGTKNjQXS+wvegGxepTH29B6VKvRCDfbyiKbX5cBb
	 r0OEsbFFuT0I0UYoNKxRwFhhBNoWg90Bk3PGF6T8WzhNRCpxWBmBoauqxpKV0vFi0rMN6
	 PsdXStTfnZfNMnr4aluTDg95mOS4rtt06UDnaGtOTIXKrVN7S0z8HseE9o0emxKZNQBdO
	 uMXiW+8ZXTXNrUfX0c+GjpblvEileNtRlPyVVAOusLWtEopStG2c2fKg//sa36IcPuwtw
	 mq7z+uNs24e0i3e+LwuSK1yxk83aLja6+YRoyO212BFHeqBQmyCwzybmivm/gEdqULg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=UCBkamiS;
	arc=none smtp.remote-ip=115.124.28.217
Received: from out28-217.mail.aliyun.com (out28-217.mail.aliyun.com [115.124.28.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E63D606A331;
	Fri, 11 Dec 2026 10:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E63D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=UCBkamiS
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984203; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=FbrZ2aL1QErZMhE8ZDDa/HEzH1NTgeSoIa7DC9tScFM=;
	b=UCBkamiSC6cKIMvaIDdwf5df1TrM1ZSCNJmCW0w8KpjuDtYA2Zp96tmIfLnkIsTIkxyX16xxRI5ZVCTlnbjQCZMS+GhSxKOaDOz7PWl5smXItRQIPCEpRRupmGezL45hHjIeTAVq02XA+ttHvCq+YEd40LP+qSTicapotrXhtIw=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07983882|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0140077-0.00253553-0.983457;FP=12116189435455508171|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034020;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kLbD2Kt_1796984202;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLbD2Kt_1796984202 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:16:42 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: sudeep.holla@arm.com
Cc: guozh23@xiaopeng.com,
	arm-scmi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Subject: [PATCH] firmware: arm_scmi: check the number of update intervals of a sensor
Date: Fri, 11 Dec 2026 18:16:42 +0800
Message-ID: <20261211101642.1859582-1-zhugl3@xiaopeng.com>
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
 drivers/firmware/arm_scmi/sensors.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires an SCMI platform firmware behind a mailbox transport; not exercised at runtime.
diff --git a/drivers/firmware/arm_scmi/sensors.c b/drivers/firmware/arm_scmi/sensors.c
index b14bb1146356..df61d63215d6 100644
--- a/drivers/firmware/arm_scmi/sensors.c
+++ b/drivers/firmware/arm_scmi/sensors.c
@@ -299,6 +299,18 @@ static int iter_intervals_update_state(struct scmi_iterator_state *st,
 	st->num_returned = NUM_INTERVALS_RETURNED(flags);
 	st->num_remaining = NUM_INTERVALS_REMAINING(flags);
 
+	/*
+	 * The number of intervals is used to walk the reply, so it has
+	 * to be covered by the length of the reply itself.
+	 */
+	if (st->rx_len < sizeof(*r) ||
+	    st->num_returned >
+			(st->rx_len - sizeof(*r)) / sizeof(r->intervals[0])) {
+		dev_err(dev, "Sensor ID:%d advertises too many intervals\n",
+			s->id);
+		return -EINVAL;
+	}
+
 	/*
 	 * Max intervals is not declared previously anywhere so we
 	 * assume it's returned+remaining on first call.
-- 
2.50.1

