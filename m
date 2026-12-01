Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144013;
	b=XNHoORYycsUcPS19PaDg70pbq04B5t3GyC8Dblt+X6loIIj5WGZKKBvsBZxcuExr6wfy
	 1BkHJy6jcyCXjvYC7BHN8JisrMtpdjQH36hUoPu9c3lArndu3oU/hwMIf14YyDtRvplt0
	 xJpWDQgb0He9+p8ZlMG48ixZfvGBSGYjCYqQZ+mIJPvtk/26jzGvUYjbi5g1p3sLvoh7Y
	 QbBUMncQYAbuHiqmO2zV16fyzgr5vNeEJf66AqwVycVzCvWTYkh4ySjaj2mTqyLdTUEaI
	 KdNtrhP1v75Ex+n/02Rv4QZoZmEswoylN0VeGvPGoagLvWFOtvBEX0vTv9zbQKfa+og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144013;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ule5IkgDm6xkF1d89X6lGkBiee8s7ejPCOGM+33FhWc=;
	b=GIyAXVcgYOjqKEJQ8WCKSQ60nXnnWU87xETL4O3kvSryK5xvtfTIwMLn6fdelX4U2Rez
	 qMvtUSpafcx477N9Vc0vQ53DLGp5S/uaIhxxV9sPX7fl96Uqxb2LTyNo9ABu0+rD8XQ/N
	 UYAW7lpE3riGFKZuH0MOU1jvy8/cdlayBhKC++c+KB7Adn1P/Xskm2Bx3Mm9SKSuIh4J7
	 qWvRaTqhBIS0Kf3CQwqyghPnRX86IvVIy6jXhkr49UBaEXKTSqyG2Vu8bF7aT8pVPvEh/
	 3UZ3y2iiEtZaa/CyeXuq/q4p90MdEWPfpnS4BaIrwct7zcqTLp9/bnJrS1KkbxtBuZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2iCj3qr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E600606A320;
	Tue,  1 Dec 2026 16:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2iCj3qr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B1351F000C1;
	Tue,  1 Dec 2026 16:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796144012;
	bh=ule5IkgDm6xkF1d89X6lGkBiee8s7ejPCOGM+33FhWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F2iCj3qruyNjpKKeFHyivBKo10MPeOEO0rDksL0c0pLH3vA34QQbJAlUw9cnw8x8Z
	 +tAQZdL5SMVcMYdcTqabd283bhCGT/VEt58ldze/eKmG8w4oEas3jnpvV4AfZqWr9J
	 hKltHYuHqQJSr2tUBEwp9k3X1SVk/fvue4X7go8ccSbH2RT87uJkE6GN767AD43EI2
	 bZuZvwZL1rMONhoG6HmTCdmelqe10noA5/JrVx9qdLtbINL7WRfcDNXkL4YLMMuCky
	 hOzeFiAb8eTlWL8EQxuIdiHM8RrmMsUXSrEjhFhnTrDOBrkjRhDnOIQW62xUtSPm16
	 454yqsAx3T4Fg==
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Linus Walleij <linusw@kernel.org>,
	Peng Fan <peng.fan@nxp.com>,
	Oleksii Moisieiev <oleksii_moisieiev@epam.com>,
	Andy Shevchenko <andy@kernel.org>,
	Dhruva Gole <d-gole@ti.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clegoffic@baylibre.com>
Cc: Sudeep Holla <sudeep.holla@arm.com>,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v3 00/10] pinctrl: scmi: fixes and GPIO function support
Date: Tue,  1 Dec 2026 16:53:26 +0000
Message-ID: <179614363809.2688278.17056266633897922894.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261123-clegoffic-pinctrl-scmi-gpio-v3-0-d61f039be008@baylibre.com>
References: <20261123-clegoffic-pinctrl-scmi-gpio-v3-0-d61f039be008@baylibre.com>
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
Content-Transfer-Encoding: 8bit

From: Sudeep Holla <sudeep.holla@arm.com>

On Mon, 23 Nov 2026 16:21:22 +0100, Clément Le Goffic wrote:
> Fixes first: a setting the platform reports off read as set, a drive
> strength in milliamperes that is not exact was truncated on get and
> could overflow on set, the protocol layer read past a
> PINCTRL_LIST_ASSOCIATIONS reply larger than its receive buffer, and the
> pins of pin-only functions were registered as groups. Then the drive
> strength conversion uses MICRO / MILLI.
> 
> [...]

Applied to sudeep.holla/linux (for-next/scmi-pinmux), thanks!

[03/10] firmware: arm_scmi: stop reading past PINCTRL_LIST_ASSOCIATIONS replies
        https://git.kernel.org/sudeep.holla/c/6dd481d5db0d
[04/10] firmware: arm_scmi: report the pin-only and GPIO flags of functions
        https://git.kernel.org/sudeep.holla/c/abe34cb926a0
[09/10] firmware: arm_scmi: add an operation to set the function of a single pin
        https://git.kernel.org/sudeep.holla/c/19d67bee3e11
-- 
Regards,
Sudeep

