Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183568;
	b=5QWsm8XRf01kNLAWC5LC9oE9WQn1qe1totpHv07p1G5JOHuZglbBbiv1DfKxByMe6WSy
	 dhcWidOTmmpTtadfzjmwwmP584PKN8ttzOfvpoym5zYUcsZfuvukH1mbyTiqzrXv0OjCw
	 4ZAbwv4ciiCM6ww6KVEoW7tr8pC13X0I+O43jrrGHimlo0mOdEt/8lT+x/OZIS7TxhaAf
	 LDXFPAyuQecuxKX0ChKzChY9QmyfwuO2vz3oSSU71ve4MKvihoIHJo67anxtvcv3Fx5LE
	 6VQu/7k6eUjjVx/zV1FeOyfjrXUBU7qz06j9KW4R/UarJO2Nfhu3KEr5JieAm0cyVNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183568;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DknK8f78U26SN9A3F95DFrzclue0SmAP7sjqOX/1gHg=;
	b=UBVYuQRWOLtVUdMZrkdg8GoCRE/Se7zbDG19P8g0XLxmNkqB20fRm9yT36iRoqm+Ubm8
	 Ve4RzJygO8OoZGkB0TeJDfoyMl1LFpllmnofroJ0sOQcupZjlTJ6MIhEbMOntImcBNNnF
	 Aj+S7R4dCQj9pcpcbJuH94ENUudp+qkB0ic4TdDIHwsOekFpbFcV7e8FzNy9xnvg4ZBUY
	 L62ZA0LYUlnrVqrXRknQWYkBbvt5ajIJqD8+EjrBwRm6/yQmAEyvHu8uOA7ZFGq2G2zXG
	 Tsc0csHjy5MXCJ1H9SJPCMaKdFGO3JQ5pAbk4IKMUUxfqbzoTi90webqv3Wtjo1F/OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsRlyzNa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17188606A327;
	Sun, 13 Dec 2026 17:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsRlyzNa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D2CC1F00936;
	Sun, 13 Dec 2026 17:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183567;
	bh=DknK8f78U26SN9A3F95DFrzclue0SmAP7sjqOX/1gHg=;
	h=From:To:Cc:Subject:Date;
	b=JsRlyzNaKZjquE7dZCORGZYrWDj51vBqhYP9stzUXUCybIYoogM/4HbqiS/Qn+62L
	 mDY/a5VEZcu/d5dQIqqCAa5aj9jNCIZ2xRHBMyUCKRtt/rXKIEGtasH+mmVtaz/DDv
	 8B5jjoGToq8l+PXKJ1VNzpYBUB1nwSNPl1DngDJZyxSfl/Li34BxR2ehcK956wbqll
	 8eopbfqEG7itb6cjGpUPOF6yHfsMlDxoQBFmUmP1k86BsjhiddeKREXspsiwCLb9wd
	 WjqD13gYll1/KmKuFjqgx8OcoNuomr7R4XFGU+/Tw1dVWKIe1DigQ1LROdFU4pClj1
	 2xwcRwh4tB91g==
From: Sasha Levin <sashal@kernel.org>
To: Cristian Marussi <cristian.marussi@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Lucas Tanure <tanure@linux.com>,
	arm-scmi@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [REGRESSION] linux-next: SCMI clocks missing on RK3576 and RK3568 since next-20261126
Date: Sun, 13 Dec 2026 12:39:25 -0500
Message-ID: <20261213173925.1577264-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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
Content-Transfer-Encoding: 8bit

Hi Cristian, Sudeep,

Since next-20261126 cpufreq does not register on two of the Rockchip
boards in KernelCI, rk3576-rock-4d (BL31 v2.12.0) and rk3568-rock3a:

  cpufreq: cpufreq_policy_online: ->get() failed
  [once per CPU]
  cpufreq-dt cpufreq-dt: failed register driver: -19

On the rk3568 panfrost also reports "clock rate = 0" for its SCMI clock,
it was 594000000. next-20261125 and mainline are fine on both boards,
and so is rk3588-rock-5b, which runs BL31 v2.15.0.

This looks like the Amlogic report [1] again. TF-A's drivers/scmi-msg
reports clock protocol 2.0 up to v2.13, but its CLOCK_ATTRIBUTES reply
has no clock_enable_latency:

  #define SCMI_PROTOCOL_VERSION_CLOCK	0x20000U

  struct scmi_clock_attributes_p2a {
  	int32_t status;
  	uint32_t attributes;
  	char clock_name[SCMI_CLOCK_NAME_LENGTH_MAX];
  };

v2.14 reports 3.0 and has the field. With 5b07c36129e7 ("firmware: arm:
scmi: Add centralized detection of truncated replies") a 20 byte reply
to the 24 byte request is an error, so CLOCK_ATTRIBUTES fails for every
clock, clk-scmi registers none of them and the consumers get a NULL clk.
37032253839a ("firmware: arm: scmi: quirk: Allow CLOCK_ATTRIBUTES with
missing latency") only matches "AMLOGIC", and the vendor here is:

  arm-scmi arm-scmi.0.auto: SCMI Protocol v2.0 'rockchip:' Firmware version 0x0

I don't have the boards, so I have not seen the "Truncated reply" line
itself, and I can't tell what the rk3568 firmware is built from. This is
from the KernelCI logs and the TF-A source.

Without cpufreq the rock-4d takes 23 seconds instead of 7 from /init to
the first module probes.

As this is the upstream scmi-msg code, other firmware built on TF-A
v2.13 or older should reply the same way, whatever vendor string it has.

next-20261211, rk3576-rock-4d:
https://files.kernelci.org/baseline-nfs-arm64-6b1c66d61849c4b872ff69a2/log.txt.gz
mainline, rk3576-rock-4d:
https://files.kernelci.org/baseline-nfs-arm64-6b1e1c961849c4b8720b1282/log.txt.gz
next-20261211, rk3568-rock3a:
https://files.kernelci.org/baseline-arm64-pengutronix-6b1c67381849c4b872ff6c6f/log.txt.gz
next-20261211, rk3588-rock-5b:
https://files.kernelci.org/baseline-nfs-arm64-6b1c66d71849c4b872ff69a5/log.txt.gz

[1] https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/

-- 
Thanks,
Sasha
