Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062080;
	b=sCtqrGjWhj5ELRmwTSYloZbWdaz9gn47dTm9x2rxB4+MWUM4IzYUEUHoyu5wfDoJ2fji
	 IoeKJahQOhXmZwKNjOhAZmRmJZyYjNv94b2xtNhIu5/85PtGiYChqEpfBcRPFm1BvpyVO
	 p29T6vmrwt5bHG6rs508OX2/mj0Bcvg7F+IAYHJ3J93+LguJmsK6Ea/05JIMQygqLsBno
	 WQUmieGAkmDdh/mbonCZqxVON83BwbLFxH7Rh2iS3Hm3W3BUMD0ZNhgNZz58qliUvuSFl
	 SmJQcmaiYSGJXJLTL9pNCTm98dTwQ+/RQHSp3MBI04xdZNk1j1931DHjfq/wA7J3PGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062080;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IGuxwUV3LrdFIp1Gky2orsR/lA/qckmulrlHAQpjQ0Q=;
	b=0Nezude6K0Aeb8f726sYsIAKnN/4tQZ6iI6mJCIxwH7Nasq1jsWyIMtYw76lgJ6cyjIk
	 tK6pMJA7AZQQrM4WL38pR7ZZiSo47xGfs00tIqYI62jjxCiiM0iXWW4JSVrPs6dVRuWvz
	 ZLAqRBiNM5BP3TnBCWrk/hYOFHJjHUwMRewU05gwY1gCFjZfeT3WHTKIFgnc1SHcC2Qaj
	 r/OTQDUSgS3vB0oalbngtjusY/owA6/bk5l0svnLQ8XeWNPNseJUphghOlYROu7gc8wNA
	 Ty8A//E/qdL3Yi4dvRSEiNwd1qY74d0vV+FTlrvRz25tSVnbNyUsierztnCkQWSkM4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTjOWc62;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230BA606A31C;
	Mon, 30 Nov 2026 18:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTjOWc62
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 197C11F000C1;
	Mon, 30 Nov 2026 18:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796062079;
	bh=IGuxwUV3LrdFIp1Gky2orsR/lA/qckmulrlHAQpjQ0Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dTjOWc62SHoLgAQ+SgJ3tfOzdqTRezdntUDop2SMyzSZcs1+vn/Q0KDiXu60bLWGy
	 VqJCXVqOedRVcJWJWc1Ff6EOkWUF+Nvvd8fJr5zLfEJ5DI2ilhkgC3HNbT87p1L5pt
	 lUj1hndIGMY8PMhWmYAQMKGk/zay8JgLN8EnE4wqLy6UU+GaT4djyrlGnlZtmgQUij
	 o30PQ1k4zymA0RvHZDDEfoKtbW0Za0ACYQ0+EOb0UOahAw8+Pbspo6Z1aQ7AEH93Og
	 OXzKGJhdu5C2r889UOwD0dyI5MI10rrP67shENTUTwswF2cw/EEw/bpvJxZxnk1Oaw
	 5JdHXrfS7EBZQ==
From: Sudeep Holla <sudeep.holla@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	james.quinlan@broadcom.com,
	f.fainelli@gmail.com,
	vincent.guittot@linaro.org,
	etienne.carriere@st.com,
	peng.fan@oss.nxp.com,
	michal.simek@amd.com,
	d-gole@ti.com,
	jonathan.cameron@oss.qualcomm.com,
	elif.topuz@arm.com,
	lukasz.luba@arm.com,
	philip.radford@arm.com,
	david@kernel.org,
	souvik.chakravarty@arm.com,
	leitao@kernel.org,
	kas@kernel.org,
	puranjay@kernel.org,
	usama.arif@linux.dev,
	kernel-team@meta.com
Subject: Re: [PATCH v17 00/34] Introduce SCMI Telemetry support
Date: Mon, 30 Nov 2026 18:07:50 +0000
Message-ID: <179606201979.2084651.18264980354005343097.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261124194841.1147072-1-cristian.marussi@arm.com>
References: <20261124194841.1147072-1-cristian.marussi@arm.com>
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

On Tue, 24 Nov 2026 19:48:06 +0000, Cristian Marussi wrote:
> [TLDR Summary]
>  [V17 highlights]
>  - addressed more Sashiko reports
>  - added a few more SCMI Core fixes that ease per-protocol logic:
>    + added more consistency in the SCMI Core Iterators machinery
>    + added centralized check (SCMI Core) for truncated reply
>      + Reworked some SCM Clock behaviour to allow for truncated checks
>    + SCMI protocol core initialization refactor and fixes
> 
> [...]

Applied to first 9 patches sudeep.holla/linux (for-next/arm_fw/updates), thanks!

[01/34] firmware: arm_scmi: Harden iterators state parsing
        https://git.kernel.org/sudeep.holla/c/2f230c3714f1
[02/34] firmware: arm_scmi: Additional iterators consistency checks
        https://git.kernel.org/sudeep.holla/c/b7c4069735cb
[03/34] firmware: arm_scmi: Make Clock attributes size deterministic
        https://git.kernel.org/sudeep.holla/c/d35843464f51
[04/34] firmware: arm_scmi: Add centralized detection of truncated replies
        https://git.kernel.org/sudeep.holla/c/5b07c36129e7
[05/34] firmware: arm_scmi: Introduce a dedicated SCMI Errors header
        https://git.kernel.org/sudeep.holla/c/20d136413e0c
[06/34] firmware: arm_scmi: Add new SCMIv4.0 error codes definitions
        https://git.kernel.org/sudeep.holla/c/2dfeafbda2d7
[07/34] firmware: arm_scmi: Allow registration of unknown-size events/reports
        https://git.kernel.org/sudeep.holla/c/0a8624160377
[08/34] firmware: arm_scmi: Refactor __scmi_event_handler_get_ops helper
        https://git.kernel.org/sudeep.holla/c/cb96c7c1ed1a
[09/34] dt-bindings: firmware: arm,scmi: Add support for telemetry protocol
        https://git.kernel.org/sudeep.holla/c/00591d75250a
-- 
Regards,
Sudeep

