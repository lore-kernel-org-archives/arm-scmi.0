Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819764;
	b=FgYOv4UnBkjYi6P0PzFza7eNSY9F3PeQSUg/LtHfKDLVey3tYAk8DBlvd7G6Kckn2CNU
	 HqCMafDu38c1KwPqELzENMQvozfZPvkBDlcdpdO/R0HCfndDVtmc1o6q4hCOaQ8H3Jsqj
	 nhMTcYjq8UdZaG8nWa5sZFHII0vsB33PXkXJp7UGDvFbU+75AAxx5Sc93cG4qLMMrnVNO
	 UkRXoRxI1XJqv9qxnwJLaciaG7VVmSCMhxqw2hKHbNedsNxqKMsbH6NZFZVr3+3Edo6vU
	 Y0u+JCn8KMepnq4aUdQW66yqdeC//tSQ0ZvKRWffjrHRhxD9wiSqO63d6VNcyh5bboQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=sWGCDcvDvrOMRcSLiREgndmqgtFjvRn6ULB6psz9ErA=;
	b=JFbWwmQCXH7/B8D4GO/WywDwwQabvh8cdGNFDItq4li9r6c2rPZfr2xMr+mShxApMz1U
	 y0gZsYdXxYL5by5mwc+WO+Lma8920H9dGzQL2+LVWd2Cq2KEjK5QYxXe2SXaGQXBrEojt
	 XwUhh0D7yXcLNJTBTZ+0wDhIy4h1TPCnMHvyMQcZCIKHJ0IcDUjtioJXt9gTYkvIWY2so
	 oC+F2/cuDWI7kjXm7YGO5i2dW7YpAuT4Ni6812w748iPH9CvzovJQPvkvj8uRt412AC8V
	 eDlCZMESUgQCGeMpk7UgWy0al7CN7VJjwc2OycDToNd27mtmI+l1HgCd4YyR7UZV6Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="XhR0OBJ/";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9375F606A31D
	for <arm-scmi@vger.kernel.org>; Wed,  9 Dec 2026 12:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9375F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XhR0OBJ/
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492f0a1b685so794137f8f.0
        for <arm-scmi@vger.kernel.org>; Wed, 09 Dec 2026 04:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796819762; x=1797424562; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sWGCDcvDvrOMRcSLiREgndmqgtFjvRn6ULB6psz9ErA=;
        b=XhR0OBJ/MspYzUtXgPdIHl0Erb2Q1SHmOHeZ15Xun9IIJ9owDnhfRqlZ7Lt1gtYDvv
         EAsUM++Uv5YDYFow1+YMHGlW2i+yIxTzu6EbpdmTGzweZxGR32TLMvCrGR4lp4PKuNcd
         6duOCS6bfmi9oRKl0kOaeNLuZD/KTt1+nDtHqErTmvPd79eTqFhAXDiWa9GzMPgaoLP1
         eAixYxUPTK0EZcwOV2pOKRHLrPXYBIU9nXo6z6V8FDgxBzPpXLe179GxSKs/EjwdEaJJ
         +5WqqwmrNamvo5kK4rFtxqeylO0RQVfR2Rn365RuezB5bxgIRek2gWO48ePTcCbfB5FB
         ud9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819762; x=1797424562;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sWGCDcvDvrOMRcSLiREgndmqgtFjvRn6ULB6psz9ErA=;
        b=drt+rWWPzUPYTtkkxoCIynGA0di9l3UJHiL0NzY27wguGCpIZZLyeIc5hrZKu6A6YY
         Gv6itMxOIXaPzKLHsBbQCazlVEQiZ1K+okE/wVHSizCBylYyREwITZ3uUI/5ZzN1WGdY
         0Jsb1/QRiflpeWEExdIE/GOAhn6pEsjk0iEOdN89PlGQK2jsz3PmorZD9cMd5soLW613
         5VWFUtGVCKCEgM3QHZRuT6N5DSbkfS6MNW9Ku9qWdOxKcziPk+H9B+8kib05zhbp6FpG
         Ek7JiqbiCL4z5AFMYDiRn8fuLJLhKgHJ2GMSOA5hNbTcPoMZ29hQBWeB5RxRy3vaH+IR
         c9OQ==
X-Gm-Message-State: AB4q+uGNGhdrQjwqeyIuyGTjwIPy5H+UPK2Mz4c0WO8U0Dz2eLU5gaIG
	L4VJTKdOSZWbgTddOFO2fx47PQlmfAf4qSOUVftP0vFh9xK6AVifjSEKCDXMjsJkx1MPSwY5hN0
	c25Qy
X-Gm-Gg: AZFdTZfCs+2MuIJb/mbi0yqpXATcm5yZTJpVdTCnzSkmH+lguh32TriaEzdHKMCmLaV
	xlN/LHqkWmstck6w71pLYwllXGejDScLhXoj5HV1TbYdM2g9Eh5hiocljlCdTJvapWvHVPwCDBw
	aqWTJ4NGEgxC62JfFNS2Wv7HeOatJ6cUPQMYdzyqku4aLw2m+NyKnQpFkpwld3UsE3P3VlbStNb
	LcBFRvlFPyDwb1p79qAbzmhXDcwLIZYpyrPJBbh7Zw3AtTT5/IMidOgYdD8QbwPgKd+l9e8ohxq
	y5tpn4ywviJ1A7hSNFMV0mes/1o6XBjuSlOnCEjsXkqht5PC7wYpvQJRiaoEt1wSBrY5ttBmR4Y
	wEnzDbMQXba0MwUV3x6ZGCIjYOJRJPHggDkgClXiIUuP0qRxfc0XnxIBkZxmKCm369SUJoaUQOh
	NH64mQDC1feerUPHGx8VGcHZTFHgIs0PZoyvZh0BcmTKq9KrXhFCZkqgkGEp7lueCqWaBEAa+O9
	V7YnpKhh8x9lS+b/Nza3I5mEf3ysZOoLPgkBi9iqMkhJIe1kaGfyqx5WUr/8eQUtjmuV8m+c4Y5
	hhzD5C9bCDzaxnnEFT8sSBQBU9hvWmvlAHWPuk+kxJ0NwnkR4MlLBghbmlBikA==
X-Received: by 2002:a5d:59c3:0:b0:4a9:df02:6040 with SMTP id ffacd0b85a97d-4e0427bd9c7mr4680805f8f.3.1796819761964;
        Wed, 09 Dec 2026 04:36:01 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:c12:13d0:d044:639a:6f37:da3c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm6392377f8f.2.2026.12.09.04.36.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:36:00 -0800 (PST)
From: Nicolas Belin <nbelin@baylibre.com>
Date: Wed, 09 Dec 2026 13:28:11 +0100
Subject: [PATCH v2] firmware: arm: scmi: Mark P2A channels free at setup
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-nbelin-scmi-p2a-free-v2-1-d2c059a25136@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAFpJGWsC/4WNTQqDMBBGryKz7pQkLSpd9R7iIj+TOqBRkhIqk
 rs39QJdvgff+w5IFJkSPJoDImVOvIYK6tKAnXR4EbKrDEqoVirRYzA0c8BkF8ZNafSRCGXfOW1
 FZ7VvoU63SJ4/Z3YYK0+c3mvcz5csf/ZPMEuUKG6CpDXO3x09jd5nNpGudl1gLKV8Ack4GiK7A
 AAA
X-Change-ID: 20261208-nbelin-scmi-p2a-free-187dac07caf6
To: Sudeep Holla <sudeep.holla@kernel.org>, 
 Cristian Marussi <cristian.marussi@arm.com>, 
 Jonathan Cameron <jic23@kernel.org>
Cc: arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 clegoffic@baylibre.com, Nicolas Belin <nbelin@baylibre.com>
X-Mailer: b4 0.17-dev

The platform only writes to a free P2A (platform to agent) channel, and
the agent frees it after reading each message. Nothing sets a channel's
initial state, so it can start busy and never be freed, and every
message sent on it is dropped.

The agent owns a busy P2A channel, so free it at setup. A notification
sent before that is lost, but it is not delivered today either, as the
channels are set up before the xfers are allocated.

Fixes: 4d09852b6f01 ("firmware: arm_scmi: Add support for notifications message processing")
Signed-off-by: Nicolas Belin <nbelin@baylibre.com>
---
Changes in v2:
- Clear in the core for all transports instead of in the mailbox transport.
- Mention early notifications in the commit message.
- Link to v1: https://patch.msgid.link/20261208-nbelin-scmi-p2a-free-v1-1-030e1cbdf4de@baylibre.com
---
 drivers/firmware/arm/scmi/driver.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/firmware/arm/scmi/driver.c b/drivers/firmware/arm/scmi/driver.c
index 7af096ede1b4..efac4265f9cf 100644
--- a/drivers/firmware/arm/scmi/driver.c
+++ b/drivers/firmware/arm/scmi/driver.c
@@ -2878,6 +2878,9 @@ static int scmi_chan_setup(struct scmi_info *info, struct fwnode_handle *fwnode,
 		return ret;
 	}
 
+	if (!tx)
+		scmi_clear_channel(info, cinfo);
+
 	if (tx && is_polling_required(cinfo, info->desc)) {
 		if (is_transport_polling_capable(info->desc))
 			dev_info(&tdev->dev,

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261208-nbelin-scmi-p2a-free-187dac07caf6

Best regards,
--  
Nicolas Belin <nbelin@baylibre.com>

