Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668509;
	b=d7wJJqz/MnQBZ8u+utFPQfEaqXgLvA94omPtSLxZKzS+jnOx7dsW70tEkEmkwCl+6hEn
	 oFwXsosOBMc2vGEQ5npMf3EPj5kqklDy1jSBItBAt/4+R4CerlD/XkdwZWt42F+kuHIsO
	 Sjq9lW/5b4TICjD2RrNRYyocnd3LLzxzwIMNHxCbA1WFstgkwfugRV37CZQPa8lvSBtWW
	 z7vVvIl3Xz/D7K6/05zMhOE33Cq2lpfffWSfrI3JSWhTR0kc5s8kvITwBIiOSX9GjsdgA
	 Aoawe+QUcG6l/Zkc9ZI6wA63DR2IxmY08CGiK/02gyJRyNzpOiBXWbGum8cgSXX7qyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668509;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UvA88q1iUXgMjOSWrCF2pcP+JlRtj+EhcIBR9WBjyM8=;
	b=bd23219KVFMV/QxsUPR6FUmdu2qMPCGqK0cqGbWrsFGp5NrUbSHG7ZsIKKqVOj4eoNsl
	 3E6raoTB0KDTKQvT0yum9yNdRlUtKYqwZQwjBWRtdS1w9BgI3uCRKZoMgVPbsQpDPUrwS
	 C+8AE0rHy8gyoNzeRzr+Bpaiibc9/upejpA26T1VKZ0kBZKkf7aWd6QUsR0JipjD4/Gbv
	 nyQNwweXMO63vQQaVq6Hho9vx2GihmptJPM9CRv4sxWTNmPVFsezjaQr3BX4p0ry3iusR
	 FCcPPR2gI2wDRzmvnALmVrQ5HS5ECTCJ0QWgT3D133FpHqNQEFF2nZTt2StqtFMRniA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3riAt33;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BDA606A32D;
	Mon,  7 Dec 2026 18:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3riAt33
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F0721F0093B;
	Mon,  7 Dec 2026 18:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668509;
	bh=UvA88q1iUXgMjOSWrCF2pcP+JlRtj+EhcIBR9WBjyM8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=m3riAt331oeuNc03WBpBE18wRMWWxHwHP35RGs4QMP0fn3IkUgSABiN6jBBFdQTSY
	 /CcC9LRpbEVf3peMakJzYg+MremZSHQK5I/ncix0ckBfVH+rAptSUaeq0P1KmXlSrw
	 ZWs36JclM2WZAG6RlfqraJoJdhtKt9MLJ5cmZjDAb9K8ZgiboQ45x0UMWjbOsndjhK
	 KLg39YlnYR1hf73YQjurpQmzYfd48nJf0kiSSw7zly55NV/AMro9oBiHQYwGuE2xVv
	 ALC+AeYYoBXyPNjCPsDovVFKMfE0QRcPSKY/l02RCbYYH1oTFZGJpmRqg/XT9LQYuf
	 1fXWU6XkApsSw==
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
Subject: Re: [RESEND PATCH v15 0/2] clk: scmi: fix the i.MX OEM spread
 spectrum configuration
From: Brian Masney <masneyb@kernel.org>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>, 
 Cristian Marussi <cristian.marussi@arm.com>, Peng Fan <peng.fan@nxp.com>, 
 linux-amarula@amarulasolutions.com, linux-kernel@vger.kernel.org, 
 michael@amarulasolutions.com, arm-scmi@vger.kernel.org, imx@lists.linux.dev, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Sebin Francis <sebin.francis@ti.com>, Stephen Boyd <sboyd@kernel.org>, 
 linux-clk@vger.kernel.org, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261202155430.918884-1-dario.binacchi@amarulasolutions.com>
References: <20261202155430.918884-1-dario.binacchi@amarulasolutions.com>
Date: Mon, 07 Dec 2026 13:35:03 -0500
Message-Id: <179666850327.22468.1867598868987668645.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=894; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=pwFrs/8Mqoq6PE9jScH5jLBv2kbHdwOxcuqqri/+sg0=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLF/kR82r49Vfb8lX98NjeFnsYc3CUqcMT8invGRMFYR
 SVrsUXPO0pZGMS4GGTFFFmW5BoVRKSusr13R5MFZg4rE8gQBi5OAZhIy1RGhkXNWWI7FV+mGIRJ
 fVGYkzZhe/upPZGyAkl5UTeK/zQcq2D4H+AaWSHP3Lsze+XElgWWOql+y1/y/LlUrig7j/f4zyw
 lfgA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

Hi Sudeep,

> This is a resend of v15 with the collected tags, no code changes.
> 
> Patch 1/2 is a fix for 7.3: the i.MX SCMI OEM extension converts the
> spread to the wrong unit, so the hardware is programmed with no spread
> at all for any valid configuration. Patch 2/2 rejects the
> configurations that do not fit in the OEM fields, instead of silently
> truncating them.
> 
> Cristian replied "LGTM" to 2/2 [1], but without a well-formed
> Reviewed-by tag, so I did not add it.
> 
> Sudeep, Brian is waiting for an ack from the SCMI side to pick these
> up. Could you please take a look?
> 
> [1] https://lore.kernel.org/all/avMtgxmGXTbTKG1t@pluto/

Given the reviews on this series, I'm planning to pick this up sometime
after Wednesday, and send out it for the v7.5 merge window unless I hear
otherwise from you.

Brian

-- 
Brian Masney <masneyb@kernel.org>
