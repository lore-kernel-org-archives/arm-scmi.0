Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200612;
	b=5WVIBPelJwEU8otn41ydHswV/063icq6z1ONVMvAZjIlI2XHzJmNKqJuXtgap8LJp4pM
	 Cf71/3nqnZvZFgetz/JEsxqzwCpwcJkVOebFxvtCHejCs/9xK70o2rYMDYpyCVoaThAhv
	 g3pUEGOBj4+C48GCl9BOVwWPoHzCMoifetd1VoHzO/dJOvws138PxuD9F8cFFOvszIexF
	 /8dZoVRxm4uoBaJKH6FOYz2gPwlVXWrMKkJ6l1numt4nzV68FYoA/OyJf8OzowtxBCyHu
	 zJ6IgdfeUHTLESm/626FEQN8S+2spFSKNrc3BuheygnypCpF+NOXBtMpQiWWwJUZ2/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200612;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XbmpBBN8JmTv/xdqNpIIHZ+El7cS9kE8MPtGgQPQzwY=;
	b=gMqpxTBI4LPr7/Fu+2xDiGtcNQJzvTtJ/G7GUropB2PxVc1ntKKu+G63dLjPx6Lx5COD
	 eTHL9J3xMhgAyQMxTQUSs9HEYoEyFN2AFpVxSgZpV+D8eE1/37vpg/k2ByyJ+vj61V/7H
	 G6AQscuY0fZnCQmrgtwttbV1EWjw1pZ60S2urDOTOqci2YSzL2ItDrDj1M5Lt4e2q5q6H
	 1T6/GOxjJ0M2V0IrH15kAaM46SMIxhczWoAIvpkjwOnWB8FlIYCGXE3EBjHfMDJFeWba1
	 f8JwwuQO0tf1waXW6pOb/2QaVchg0b3KTEUvQepH8sL/DoHtakn9O/8JTfegAEQIi1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Rcs85sDJ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 898F1606A33C;
	Wed,  2 Dec 2026 08:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 898F1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Rcs85sDJ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9188D1570;
	Wed,  2 Dec 2026 00:36:47 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2666C3F8C6;
	Wed,  2 Dec 2026 00:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796200610; bh=KGB5FcBhXA3AyAK9qL0/loYG4LKjgJz9sJ4hafyfmKc=;
	h=From:To:Cc:Subject:Date:From;
	b=Rcs85sDJMGP6nTnWRxuD8qMDqPY3CMFJEJkgGqiNHW7dvukM9dGU9YVSErRt+bc83
	 8y3joG1RnTOvRIlhA1N/6LoaMOOor0En0s1d0FqqnFE6rgYRvqVmbP32GI1HK4Xvxo
	 cEQbI5JZdTL8gRHq3dpBfm5UgfpQC1X+Cy/Q7stI=
From: Philip Radford <philip.radford@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@arm.com,
	cristian.marussi@arm.com,
	Philip Radford <philip.radford@arm.com>
Subject: [PATCH v1 0/1] powercap: arm_scmi: Keep protocol ops private to each zone
Date: Wed,  2 Dec 2026 08:36:34 +0000
Message-Id: <20261202083635.619055-1-philip.radford@arm.com>
X-Mailer: git-send-email 2.34.1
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

Hi,

This patch addresses an SCMI bug reported by Sashiko. Global powercap ops
were at risk of being overwritten with an ERR_PTR value if a subsequent
zone failed during scmi_powercap_probe() in a multi-instance system.

This patch stores the pointer in each registered zone to avoid this issue.

Based on v7.4-rc3 and tested on a multi-instance scenario on an emulated
setup.

Philip Radford (1):
  powercap: arm_scmi: Keep protocol ops private to each zone

 drivers/powercap/arm_scmi_powercap.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

--
2.34.1

