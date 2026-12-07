Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639150;
	b=LZYOIdFfPvRZtssX6z2n5MnimH7ovhwwny77d2lL55vymqE1BqZnPRGNhxWAu/HAhIT4
	 RYATgOrexwK2zJZrGmAKu6/19N4tDsHT+FuVcNohlTdMt1NM5wfq58umUG3wwGX9BNFPi
	 4vsWQ6ANKEnfZbSdAmu9PkJY7NSfkUPNnVScO8juNlxB4ZuT4vtgAyzOZpq9J17ancuve
	 /GgtFxWhWbOqWKjrMcdYhpddEUBAiUlA7TaNVQsEf1f95cbZUa49B+mTSpojxZIMMRpE9
	 QZu+Iv3tLwPxVSK5ojpAeXFm0DqDStn0hypBg/UrUJWqSfjmeCfj6j8LwrAb6SUo/NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639150;
	h=Received:DKIM-Signature:Date:From:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qvewcnjVPFi/3oTJf7wr756A2MCK0Nl/oik4pRtA+Mk=;
	b=KzC395WFR2IIUnc17KWpDYMHQNb/1FIAuksPyhG7C8Xku3q2g24AotRyaBDFllH2MGMv
	 rtSmA0txlRJwZI98hDiMuphYaSerUTfabY9e2K0bDNknAUZYtQaf8TvAmF7URTJCXsfi5
	 6FBiEFePmFhYP5NuWkGDYxFJnPDpaMB7JDutLhYhxC/liDLCeVmfEM2rRhTW9UXvy2Xjs
	 IQ/vw17L/zCfZeA7VUJaEfiUG0+J3xBiYo9Qg+gLtw8OmxsPxTAeWMvreIfusxvInhw9M
	 obPMAvgGUUjTHcn44Wd2ouv1h4L9DXULTN03xhJSh7QKVpsjUO8w0VUFFqPziR07SLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDOPHpKG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA49E606A31D;
	Mon,  7 Dec 2026 10:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDOPHpKG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 907BF1F00A07;
	Mon,  7 Dec 2026 10:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639149;
	bh=qvewcnjVPFi/3oTJf7wr756A2MCK0Nl/oik4pRtA+Mk=;
	h=Date:From:Cc:Subject:References:In-Reply-To;
	b=UDOPHpKG4jOX2OeRwTFnQLrQuwFQPHpwsQvgEuqYJMHeKF5jqWGG9LUdhlrnlZqGB
	 HCwEk4kZtLlsspMsfQ+NM/fei6Zq9tIE+SePfnVF4lAds5b3DA4RV459ktjYhssgcY
	 6A04wxlzlWM0JL1pseMBUnKCQch354KhQQxDEzWKmJ3pRG4N4tNMtzQB72BAwPsOPK
	 26LiKpIcrgE3+jPV/0jzqW70o/pqakuTxBC9Od0H+aJC46NX6WeZUEBo0TLPeyNmp2
	 og35t5asX45XXFaEfRFVLUPx5KzCH1Iy3LX7gXwpKDoSCEv+OniKQDS7saJfw+9Fi4
	 np2ha2bZwS6bg==
Date: Mon, 7 Dec 2026 10:25:46 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Philip Radford <philip.radford@arm.com>, linux-kernel@vger.kernel.org,
	Sudeep Holla <sudeep.holla@kernel.org>,
	linux-arm-kernel@lists.infradead.org, arm-scmi@vger.kernel.org,
	cristian.marussi@arm.com
Subject: Re: [PATCH v1 0/1] powercap: arm_scmi: Keep protocol ops private to
 each zone
Message-ID: <20261207-paper-dingo-of-atheism-c7cae0@sudeepholla>
References: <20261202083635.619055-1-philip.radford@arm.com>
 <axYOKgGmYmx9D2wv@shlinux89>
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axYOKgGmYmx9D2wv@shlinux89>

On Mon, Dec 07, 2026 at 09:38:50AM +0800, Peng Fan wrote:
> On Wed, Dec 02, 2026 at 08:36:34AM +0000, Philip Radford wrote:
> >Hi,
> >
> >This patch addresses an SCMI bug reported by Sashiko. Global powercap ops
> >were at risk of being overwritten with an ERR_PTR value if a subsequent
> >zone failed during scmi_powercap_probe() in a multi-instance system.
> >
> >This patch stores the pointer in each registered zone to avoid this issue.
> >
> >Based on v7.4-rc3 and tested on a multi-instance scenario on an emulated
> >setup.
> 
> scmi_pm_domain.c and clk-scmi.c also use global pointer.
> 
> Do you plan to address them?
> 

I have one for scmi-reset and scmi_pm_domain locally but not yet clk-scmi.
Thanks for pointing it out. I wanted to audit all the drivers before posting
those fixes out, will do in next few weeks.

-- 
Regards,
Sudeep
