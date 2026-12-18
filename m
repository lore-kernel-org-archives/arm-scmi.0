Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607789;
	b=OtCM8UtnzK6j/H0KeSTMM8ARSPz8diGQpgfNtrs7wTVHhCQaSSu36ASCIsSPvdQJWmuE
	 QxzrrvB9yOBI0SCd3bqlWTbC3EP1h2tw2Ud+Veg9MdJTW2yVE+vkqWY8dySdzd/h0Kfak
	 /K/UuNLhNep38cTZlIm/L9wOycl0fgypCLdpk37ml5jPpCOUx53aOUU/QvHfhl7YM2pJx
	 JmMhjz1b6XaPL/I9sYJBRFvZ0FZ0uR8ugd72RcJz+oQhA78SBMGi6xI5WUsLQ2WLSPcK4
	 3Zz4zen2OjAmVzrgVQKVFAqyLDbbj4RTX1JmbIFkgvgIxlIIn43ZCIjgpW0FneEQtCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=W3wgak/Am/+halDMqFoyseCnST4Kd5RoU4GTPQZfibw=;
	b=ChBiSAx5c1rWVHEjKzK2W++Yh8TpBxwLsMzBkRoo54ZevcgFGygNmtmPfJ5XcKKm456R
	 kCKYaSEXQ1dj3agUvnu6iIrIIupYi1LRiCyep+gwzfjIVBbrHlyKmwRpyAlky4l111Ptx
	 gwPE6l9ZXnGDTUL/q0q2qkoPr+3zwvc9r8ftLL1FmUl6/YjmPRbWZ+nEVSjIH1rj4JRqh
	 7gvYBmuxwoS8A6pS20scAozVc+xpkLiuW1RkYPz0KhNucFkeSrZjW0nxaYFOXpGZnKRKR
	 dC9ZWhPmpPIDl1+jxXMgzLH3uITnTGlRHUHIMmb+eCvodPjKOFeCzQe182jt0CWfqDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iDvLeBpZ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5BC606A683
	for <arm-scmi@vger.kernel.org>; Fri, 18 Dec 2026 15:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA5BC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iDvLeBpZ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1259060f8f.1
        for <arm-scmi@vger.kernel.org>; Fri, 18 Dec 2026 07:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607784; x=1798212584; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W3wgak/Am/+halDMqFoyseCnST4Kd5RoU4GTPQZfibw=;
        b=iDvLeBpZ3dwcuVQ10Ne8CgAue5ido2k57dlL4BZJp6s0awJp5JubuJCxDWxH1HeGLm
         oOiU3p7XM28/lTgQxuHSUmotMPAdRjq2zTnDb61qySnTRAOSFkiIarmNxgIKZg9hRb4w
         8/XEMSR++XyMtsV7u7PZ6Xf8dLFRisys0nUrq6MVTdmWwxLto4ytKmDtqRvHUA+DCvvk
         El+g0mNQVxoFi04zwmKxernA3JZc1kS0W8Ib6Dlx38Xx/wME2sW9BJCaLDcEi/WCF7dv
         i72fdYXROuw5jPfbHHWikm7r9nFGLcodrhVtHG2TUkVLyLDAD9jfm+7XWLNIPOYHVlFo
         O3ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607784; x=1798212584;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W3wgak/Am/+halDMqFoyseCnST4Kd5RoU4GTPQZfibw=;
        b=V/95KqIC2fr5zM03rEoyD+vi1zXOgsf8SJyRYvUHY4wmxlmhfsBQzeDdg7gyxRVx7f
         BOrlY4IdCczSSZaBNN5G3yA2geadYfqTzMh0kaBRLCMTMFHe0ZgRkq6WzT20emQiy1jz
         qIRdhotRLcEUlQkpPfMG6nstuXLb57PS5vwIGdosJ7neu5ulokHiH/ubEDpXoX6VflH6
         AqDpwesLS6LCLLugY0jEWsINFrDR6CLb6iULA5NoQT7C0SeBko4R7XM34LjcfenFa3Pa
         d9+Ow9P7mkyBZX0NI7wjd7sdUDg/E7HqICV1qZIWHnSZqBrGk6uYT+VFe+Qg3/0NhENu
         YkLQ==
X-Forwarded-Encrypted: i=1; AL+hErGoDe6tRGIwxGyRaVneu6PvWkPTMUS1XG16cROGV4OLUeScxVxMfmj/AqIFi9/nVQoTq1V2AwqKcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBfocK/NWtomY9hGAUOZhAKdeZUJ8KxCtwSdmEfP8rAY16k9/L
	StSZBjzzmP9kMuAmNWGjVsN+n+h0HPRdvEkLwaS3gpb9hol2Qi4y7zTmI89pREpWZTU=
X-Gm-Gg: AZFdTZdLoZ3KVyJbiGxNulXu08NbNUEdHg8f51JZYrBgmewShC5vFlhzRZmg37xdkuV
	724eU1N7d3KqReXs74REKFNxfxhRvJ0gSMC722k2dRswW8i5ziruRmoYrXyF4Zrl5WwPYcc/6Jd
	D/9xFSu1P7gYCeYKykD87Ea5ciVQX1mENORA561VfHEETbviZ9dPRk4oyHWCXO7xU+rGshpeJ0H
	/heHwuLVJMbXgYgB+7Y0ALgClNmO5emdwxoiXqN+udZc/VNA2bUkBMrdCrFge0B8Zdp3fWpWsnm
	qZYQklyG/vYuh3vrJjPp/0GYuKVZ3Mt7smGZptkvBo58xyHwZ2b2kPH7IshfSkioIOLVqXH3ebe
	UOYV7C7kVErLFszteBW2rtt0GADd4Raq0TeOyeB+YPrIQW5CxR/5Gz3wJNPUbEh1DRlNS2QnIis
	mOT90jNf+uFkD2HAi/TWUMD/B2hqeJQlW2vMDoh+DdbEuKjlzVk9TAaATjk01ncEkKQ+DnkybB4
	qzd4EgI+oaCojeJl1o+gJe4maEiw0w11WzBinFqE1GyA3fu39RFI4c0d35fXiIbwwwC6lbnCqRw
	RQZWvvbHgfshnNRE+TfwxlavFKjZbOcSAQLQV0Ctel8Lg0COaemGk6zpQYHAStzWJTQZr6xtAL5
	JZ5swjwF3q3oDhCDT5Z7xEzsySmu/LGkgBJJFRg==
X-Received: by 2002:a05:6000:24c8:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4ec1d6a6415mr11987441f8f.39.1797607784113;
        Fri, 18 Dec 2026 07:29:44 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm20619088f8f.33.2026.12.18.07.29.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:43 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 17/20] hwmon: (scmi-hwmon) Use designated initializer for scmi_device_id array
Date: Fri, 18 Dec 2026 16:28:13 +0100
Message-ID:  <465e71d967635938985b331d9ccb0f137ed7c780.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=755; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=d03GCXzwCyltT5P+rpQCdA6X1yt6ZK3q1mbBsUMFFxY=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVE2FcESIMnwbpaI3M+hjiW/2LxVACFKWvKej lWfsEZUxACJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRNgAKCRCPgPtYfRL+ Tgc6B/935p2j4INdMEipTLj6U6kbCrJZCeaJ2fRswXCC893nxwCIBzgH42IpNT7dxkz5fS4iBwM WSfsM2Bm5tco+32kBVfbzxCqwZzLT/JWf5xbIMv2RCidj7/a9GJWRpjDloLqB16WFCwjaYUqFzS 5k4oGxQneDNdTXbCxcgEh++MfLEc6EZm77UZdfNESrVI49xA3ZwIaXWoP+hkQySD5DxlSA6nO3V gCDWCpKyEq9EPrSNEF1DdjAX9tJpAoLZlMCQ7Tp507hWZnlRLIqbzypwHhtw4GoN3jy/XT+u6xi 7KtV8ppeN00wU3eRTkYI4uNRxeMLzqBP+RQ8zVuuqeou/UQp
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Named initializers are easier to read and more robust to changes of the
struct definition.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/scmi-hwmon.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/scmi-hwmon.c b/drivers/hwmon/scmi-hwmon.c
index 9762b296e3cf..f4937dca354c 100644
--- a/drivers/hwmon/scmi-hwmon.c
+++ b/drivers/hwmon/scmi-hwmon.c
@@ -370,7 +370,10 @@ static int scmi_hwmon_probe(struct scmi_device *sdev)
 }
 
 static const struct scmi_device_id scmi_id_table[] = {
-	{ SCMI_PROTOCOL_SENSOR, "hwmon" },
+	{
+		.protocol_id = SCMI_PROTOCOL_SENSOR,
+		.name = "hwmon",
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(scmi, scmi_id_table);
-- 
2.53.0

