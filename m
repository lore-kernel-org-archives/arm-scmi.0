Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943957;
	b=dhLpq3HwCVcaUQORoB/CsMKvytEudaW/nfie5Mw8iYYqwbY+BvcSExz67ZywF7cy04l8
	 OGbW+WZ7gQdrTHwlZupJOsWANJaXEDbbl29qSbxtJrO6Iv4IpUhhhDrHcf1VfQMYT2gMw
	 jQvFXsF8zdZ2vtFspQC1NzS3v65iP3vvfPEj1n/6iVF81OLYwBQHXKrlO1p/4Ub7ir2QB
	 pxFOERkKZZeLLNbTrBbHl9mWhruCdDFBe6xlgepsSqUUeR3XG1GZjzZGS3He4uoZZnZdt
	 55PaDrKhYugzJGFdpVHOHAgLA1NzEGvZQJ0QrWS5ZqAC6f4ICTalZws+U4ZrVAFOw4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943957;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=+chttVh/EzqAbMNB1INbsxCIBGvPN2r5dwpmZ+zebZI=;
	b=bgJzjHist3BI3e9COiTAxLlvk5D/BiwzftEX926LvnD8JBKhs/c5glY3CkJffaYRRjQC
	 IkVJrMH4I2QqxZhLwx3PZhbMJZP5OhPpt8TT2QqENTBaHhNZupbM6Fzv/t5+0sV5TMRWK
	 GwRAR6CrHK0V3wrplQ7XJ+G0HBbhrI5Kr/w1eVDXzFLJ5+JmHNnccXrb31lAqbWZ5DKyB
	 zY9MftJa5v9lqH8B8ikwcle7QKo9J+jCwq/O1R+o/yXOYVC+BOv3LhVQQPhXj936P/44Y
	 4M9goT55fz06JlHELqneZqKaUs1mJJViydolgKWoMQY0DhEOgYNxD1UXdko+lAmN0gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FA0606A31C
	for <arm-scmi@vger.kernel.org>; Sun, 29 Nov 2026 09:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42FA0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b10d24345dso84338167b3.3
        for <arm-scmi@vger.kernel.org>; Sun, 29 Nov 2026 01:19:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943956; x=1796548756;
        h=content-type:cc:to:subject:message-id:date:from:reply-to
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+chttVh/EzqAbMNB1INbsxCIBGvPN2r5dwpmZ+zebZI=;
        b=qpWz59C6cN1MOUh7OM1Wq/nOPMwJ5n8DwHppHwIv3ZZ714ZhE0Q8HtdNiQx1fyk9Jp
         FjBxy8+YjbysMnFnuozq4WnFgaVn4w904dGpLacqg8PNzOXwZMJ7AybBqEsQkWmpbQuY
         +/nzTz7rA0CQK3pvfubiqBqlpRdkTuxGJLPbab8VMqJwMIO/hZ+x5MgzmMzNNUm5dF03
         OPuZvN8dXlzWkbYC3Se3gu12sn119xQoZE19K+sKpKk2EH4cgFgSZJKuK79rUEQppFvy
         Ly44Afi1e8G0SPw36Xq91jhY5uUqeydPU0s6BijIG2AoVBDlwPhvu96B1WldEC3YMul+
         d2oQ==
X-Forwarded-Encrypted: i=1; AL+hErEuojYo4eNBay4pDibfjogHCHiX6PhvVnsm4HYwPvHTEhaNy4+AYErvLIKMnrd9NHmkxLa+IkMttA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9jqRx2pSYis+FHEY4nLTy/kMFdbWOQ4Eak5h7arRqRpEywD3D7
	ZdajZSxhGL/78hsU89EO9ubhHjzx9gH4zwQwLrGM277hHHkWGfWHqP+W75XH3dvS
X-Gm-Gg: AZFdTZfoDOy23Y1e+sdM1kdlSKgDdXFHKwX3eWR4L14Ao+Co159apcd8ay49M7OeV0J
	LOcN58il3JQ9KaCjTMcRxKzy31Xon9Vo1YY6zo+RlG6nCGdX3s41gjro3telVBa0E12B9zJazlC
	uVwM1/fieZnGhIN8ww7W7wqdibrMDDOoXQ/YygYDWBEzZoLLtqtA1TAsS5wHo4v8WtW8W/0r2KZ
	yi8XFccLQ2eG3OPrSCDxQb291eA11x/ycHKZaAzVhBJFEkHlPexbw4OYXEjNGxZC3kfJw9rKn3t
	x/NgT9LJSR6Boweygt0wajmyiBdc3R2a7DXjHpq/5H7UD6JIvKA3Tu3s4Zu9285Et2qMrEE0G3P
	krhduYWIQRjiQ0a9OzDLcn6Lh5nndab68cpnegfFULUuELuCuKvMcW4NquJgjFPl4mMZJrJ9409
	Zg+XWvmsyP7vvdNZ9OdJVum89sbO+gRR3Phe+j9sn/KltzuX9aH3dsBLlZNtdK1qecFmqD/czNT
	zhgzlW2uH/A5e1vhxo3WtSCjHWK9MlRpGL9REC67H5TAJBH3RABrAy7tDP6vLd+Y8o/9GLVeg4C
	JRDhbSUZQXLHb+uSKkghCcRMX249v6mo78OiPYY7AaHJ9YKI0xDBILNDo3Fqz6QIrmzhl3x6sKN
	qG2dgqeV0YwkZRcQJxrVZQJQLcFT5C6zN2fnr0RQVGekqZ2cJTmx4QE377g==
X-Received: by 2002:a05:690c:63c6:b0:8b4:cc9d:967d with SMTP id 00721157ae682-8b520513e7fmr125732437b3.59.1795943956170;
        Sun, 29 Nov 2026 01:19:16 -0800 (PST)
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com. [209.85.128.182])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202bef08sm116692447b3.20.2026.11.29.01.19.14
        for <arm-scmi@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 01:19:15 -0800 (PST)
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b315dd057bso57237687b3.1
        for <arm-scmi@vger.kernel.org>; Sun, 29 Nov 2026 01:19:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHcNXizOpAoun7VbVUxLw34SOY8O3v5L/TZ/QJWV2inAiE+w1mpYhw7pZv17mX69/k+h/u4sfL46Q==@vger.kernel.org
X-Received: by 2002:a05:690c:e1cf:20b0:8b5:6873:529a with SMTP id
 00721157ae682-8b568735a4emr47206977b3.3.1795943954176; Sun, 29 Nov 2026
 01:19:14 -0800 (PST)
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Reply-To: tanure@linux.com
From: Lucas Tanure <tanure@linux.com>
Date: Sun, 29 Nov 2026 09:19:03 +0000
X-Gmail-Original-Message-ID: <CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com>
X-Gm-Features: Aa3M54pH62T4ybibLvBqugWytfnCdvdO9DgxwEyd7hvehWQo0ii_XV3kPDqIPDQ
Message-ID: <CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com>
Subject: [BUG] T7 SCMI firmware: CLOCK_ATTRIBUTES reply is too short for the
 clock protocol version it reports
To: Jian Hu <jian.hu@amlogic.com>, Chuan Liu <chuan.liu@amlogic.com>, 
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Nick Xie <nick@khadas.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Cristian Marussi <cristian.marussi@arm.com>, 
	arm-scmi@vger.kernel.org, Linux ARM <linux-arm-kernel@lists.infradead.org>, 
	linux-amlogic@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I am working on mainline Linux support for the Amlogic T7 (A311D2) on
the Khadas VIM4. The SCMI server in the T7 firmware sends a reply that
does not match the SCMI specification. Because of it, linux-next no
longer boots on these boards, and mainline will not either once that
change is merged.

The problem
-----------
The firmware reports SCMI clock protocol version 2.0 or later. From
that version (SCMI v3.1) the CLOCK_ATTRIBUTES reply has a
clock_enable_latency field at the end, so the payload is 24 bytes:
attributes (4), name (16), clock_enable_latency (4). The T7 firmware
sends only 20 bytes, without clock_enable_latency.

Linux log, one line per clock (37 clocks), with a debug change that
only warns:

  arm-scmi arm-scmi.0.auto: SCMI Protocol v2.0 'AMLOGIC:' Firmware version 0x0
  arm-scmi arm-scmi.0.auto: Truncated reply - HDR:002C5003
expected:24  received:20
  ...
  arm-scmi arm-scmi.0.auto: Truncated reply - HDR:014C5003
expected:24  received:20

(protocol 0x14 = clock, message 0x03 = CLOCK_ATTRIBUTES)

Effect on Linux
---------------
linux-next now checks the size of every SCMI reply ("firmware: arm_scmi:
Add centralized detection of truncated replies"). With the T7 firmware
every SCMI clock fails, so devices that use them do not probe. On the
VIM4 the SD card and eMMC hosts fail, and the board cannot mount its
root filesystem. Older kernels accepted the short reply, but they read
clock_enable_latency from past the end of it, so the value was wrong
there too.

Two other replies from the same firmware are also out of spec:
 - CLOCK_DESCRIBE_RATES: Linux needs a quirk for it
   (quirk_clock_rates_triplet_out_of_spec).
 - During SCMI initialisation Linux logs "Malformed reply -
   real_sz:8 calc_sz:4 (loop_num_ret:1)". I have not checked which
   command this is.

Firmware on my board
--------------------
  BL2   : Built 11:37:41, Apr 12 2024, t7 projects/t7 g6adeddf
  BL2E  : Built 11:23:05, Apr 17 2024, t7 projects/amlogic-dev g31eecf9
  BL2X  : Built 11:37:21, Apr 25 2024, t7 projects/amlogic-dev g767c913
  BL31  : v1.3.2(release):2dd964006, Built 16:38:51, Feb 1 2026,
          t7 amlogic-dev-1.3 g2dd964006
  BL32  : ATOS-V3.8.0-ec8c40b03, 11 May 2024
  U-Boot: 2019.01 (Aug 02 2026), Khadas VIMs mainline build
  SCMI transport: SMC

This BL31 is the newest one Khadas has published: khadas/u-boot branch
khadas-vims-v2019.01-mainline, commit a7b06ca0498f ("bl31: bl31_1.3:
bin: update to version 3539ff675", 6 Mar 2026), which contains Amlogic
BL31 commit 2dd964006 (16 Jan 2026).

Questions
---------
1. Can the SCMI server send the full 24-byte CLOCK_ATTRIBUTES reply
   (clock_enable_latency may be 0), or report clock protocol version
   1.0 if version 2.0 is not fully supported?
2. Which other SoCs use the same SCMI server code (S4, A4, others)? They
   may have the same problem.
3. Khadas: if Amlogic fixes this, can you release an updated firmware
   (bootloader) for the VIM4?

Boards that keep the current firmware will probably still need a
workaround in Linux, so a firmware fix alone does not solve this. But a
fixed firmware would help everyone who uses mainline on these boards.
I have copied Cristian Marussi, who works on the Linux SCMI code and
wrote the new size check, so that the firmware side and the Linux side
can be agreed together.

Thank you,
Lucas Tanure
