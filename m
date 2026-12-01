Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144209;
	b=VFf2CylvlGuxSa3Wzw3GExP7apF7z7OP8v3owVeBnr98Wond0K+zYyRO5u1tzN6r+ce8
	 qX2LubmwglLX06VUX+SdFNscSluxH+xjP1e/8h95Cp+o/Do6HpMIFwgsiKYuo3B0cmkM5
	 TuTW561+yttBE1JklX3y5P+ZH59R2MvrtPaT3dtSWzYp20s7uZgdIl3/c3oxBiivaEza8
	 2iYma0LaijURPWe/H4zUf6leXrNXJvvwTjjFDHbSy22Qc74+gyt9S+nZoBAURehr36efr
	 CEivKVVc+u2du7jhc3tD/YjVFE7+Bs/NLPTYxRaCBp6aBtmFbeS60HLhXAelyquSWcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144209;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HXxkb13ap4PMRWSceetpsVw6Y2Hdrv47OFoywAJivLE=;
	b=pfnbUMOacgdKKRB/zoDAYMwRcFoaS7erCaOmqFPrii39AO+7JS8HhaS/k7mCZFGMyZnT
	 JDtYLCQWozuHQhOmsD+bXJ0K7IKmHoTjdY/c34qBFLVCixhlTAMGuc791nU8gKK4mavqp
	 ++K54bFglOyKTcwz6LR2E37t7vBEpKP+EW9VuyGjVU93sEYCAsQxnRfq+qbRokSopanh3
	 QEXaRBehHKt78F+sy77+i8PmcPBv+GkoP+Tpy7846QsEWZg/T0QrTr9nCJ7cZvEY/OFk+
	 ec+TEbaK7pdCx5zTxHtSD95ql4pVNu/hwyfBSdd/dU0rL827nzVl1gm6+rIXMjyrsCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAbVDCvh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C9D3606A322;
	Tue,  1 Dec 2026 16:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAbVDCvh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA2B61F00897;
	Tue,  1 Dec 2026 16:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796144209;
	bh=HXxkb13ap4PMRWSceetpsVw6Y2Hdrv47OFoywAJivLE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kAbVDCvhATpioMJnX4lFHH/1enwEanD5AfOnvmjV9itlhrEPql2PKL+mez9fyxKMh
	 edznH6tqfy330c/XABh4B2FFfLIPsRpuaJVTq+5jc9drSTMzUfFq/aubdjsEDnlqi7
	 oneELhqxlwiR4YVMgw7IX0U2HBYr6BGOG6W6P+0r3+/dD/phL7TZYU6x3emyQEvgDa
	 Iji5GWiAdhG+fCjiw5fbD6YiYijedsWT0a35gGQuv2mqa08pRM/m5un6d5OThfLx9c
	 R/a8qB4W1ljZS/uc3Zd5AVi4THpk3k/NouXWM/52mBsE/e+pmXj1y4K/3MhJCv1Vbu
	 sSzp98U1zxbSg==
From: Sudeep Holla <sudeep.holla@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Sudeep Holla <sudeep.holla@arm.com>,
	philip.radford@arm.com,
	tanure@linux.com
Subject: Re: [RFC PATCH v2] firmware: arm_scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency
Date: Tue,  1 Dec 2026 16:56:43 +0000
Message-ID: <179614406498.2691031.6291895284692435480.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129193702.3730319-1-cristian.marussi@arm.com>
References: <20261129193702.3730319-1-cristian.marussi@arm.com>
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

On Sun, 29 Nov 2026 19:37:02 +0000, Cristian Marussi wrote:
> Allow for out-of-spec CLOCK_ATTRIBUTES replies with missing latency field.

Applied to sudeep.holla/linux (for-next/arm_fw/updates), thanks!

[1/1] firmware: arm_scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency
      https://git.kernel.org/sudeep.holla/c/37032253839a
-- 
Regards,
Sudeep

