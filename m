Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8AC606A334
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPxLxbE3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28022113B87;
	Fri, 18 Dec 2026 23:26:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 13CD0113B87
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:26:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F0DF944929;
 Fri, 18 Dec 2026 23:26:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 815F51F000D9;
 Fri, 18 Dec 2026 23:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636393;
 bh=qhnuhbQjzhd/OnrHuCfaG/23bepTVMZX6D3soUG8+tA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=KPxLxbE3xenpipZOiHO+WVhuegOcWKFkrG0qF5kWLjRwGuVtw4XABKzgvgIcu8dsg
 FXngQT0ZLT+5GnWJGGR7q9psQubdQvavYNFvGn1V8qh61jETUc4a+5ZMIDVsv/PPGe
 UQXZslj8Hc89APHeh4+5IW1keRmNg8cGYZ84EGIt1Cf2mOn4s3AYc38DeKPdt08Ye7
 oQyzBdlktBYLHxlO/cfe30DE3LBfQgYWzV4PardK/7HGdoQjv8rFG7NKm/gZr1lmzK
 B1ra0HSMLuSVbK7eLx6iyN9vZLA1hh7Clu3lrqnE0BzwF7sIaCIH53hcXZjAdhOmpE
 4ParE+3f9V1Vg==
Message-ID: <sashiko-outbox-278776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 29/70] pmdomain: qcom: cpr-common: add the CPR3
 software closed loop
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-29-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-29-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:26:33 +0000
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] pmdomain: qcom: inverted BUSY poll condition in
  cpr3_loop_request()
- [Low] pmdomain: qcom: unconditional quot cache update in
  cpr3_loop_set_targets()
- [Low] pmdomain: qcom: cpr3_loop_* APIs omit locking and sleep-context
  docs
--

commit 128a7fe079ac8badf82f7181c83ce21695905846
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pmdomain: qcom: cpr-common: add the CPR3 software closed loop

This commit adds shared CPR3 software closed-loop helpers to cpr-common for
controller initialization, target programming, interrupt arming, and
request/ack handshakes.

> diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/c=
pr-common.c
> index 7bb5457683dca..7a44cd6ee00ae 100644
> --- a/drivers/pmdomain/qcom/cpr-common.c
> +++ b/drivers/pmdomain/qcom/cpr-common.c

[ ... ]

> +void cpr3_loop_set_targets(struct cpr3_loop *loop, unsigned int thread,
> +			   u32 ro_mask, const u32 *quot)
> +{
> +	unsigned int i;
> +
> +	for (i =3D 0; i < CPR3_RO_COUNT; i++) {
> +		if (!(ro_mask & BIT(i)) && quot[i] !=3D loop->quot[thread][i])
> +			cpr3_write(loop, CPR3_REG_TARGET_QUOT(thread, i),
> +				   quot[i]);
> +		loop->quot[thread][i] =3D quot[i];
> +	}

[Severity: Low]
Should loop->quot[thread][i] only be updated inside the if block?  When
ro_mask & BIT(i) is set, the register write is skipped, so overwriting the
cache desynchronizes it from CPR3_REG_TARGET_QUOT(thread, i) and can skip
programming the hardware when that RO is later unmasked with the same value.

[ ... ]

> +	status =3D cpr3_read(loop, CPR3_REG_IRQ_STATUS);
> +	if (!(status & (CPR3_IRQ_UP | CPR3_IRQ_DOWN))) {
> +		cpr3_loop_enable(loop, false);
> +		readl_poll_timeout(loop->base + CPR3_REG_CPR_STATUS, status,
> +				   status & CPR3_CPR_STATUS_BUSY, 10,
> +				   CPR3_LOOP_TOGGLE_TIMEOUT_US);
> +		cpr3_write(loop, CPR3_REG_IRQ_CLEAR,
> +			   CPR3_IRQ_UP | CPR3_IRQ_DOWN);
> +		readl_poll_timeout(loop->base + CPR3_REG_IRQ_STATUS, status,
> +				   !(status & (CPR3_IRQ_UP | CPR3_IRQ_DOWN)),
> +				   10, CPR3_LOOP_TOGGLE_TIMEOUT_US);
> +		cpr3_loop_enable(loop, true);
> +		return CPR3_LOOP_NONE;
> +	}

[Severity: Medium]
Is the poll condition on CPR3_REG_CPR_STATUS inverted?  readl_poll_timeout()
exits when its condition becomes true, so status & CPR3_CPR_STATUS_BUSY
returns immediately while the controller is still busy instead of waiting
for it to go idle, and stalls for the full 200 us timeout when already idle.

[ ... ]

> diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/c=
pr-common.h
> index 575d4409e89ec..1e410803bcadf 100644
> --- a/drivers/pmdomain/qcom/cpr-common.h
> +++ b/drivers/pmdomain/qcom/cpr-common.h

[ ... ]

> +struct cpr3_loop {
> +	void __iomem *base;
> +	const struct cpr3_loop_desc *desc;
> +	bool on;
> +	u32 irq_en;
> +	u32 ro_mask[CPR3_LOOP_MAX_THREADS];
> +	u32 quot[CPR3_LOOP_MAX_THREADS][CPR3_RO_COUNT];
> +};

[Severity: Low]
Should struct cpr3_loop and the exported cpr3_loop_*() helpers document
their locking and calling-context expectations?

struct cpr3_loop has no internal lock, so callers must serialize all
cpr3_loop_*() operations externally.  In addition, cpr3_loop_request()
describes interrupt handling in its kernel-doc but calls sleeping
readl_poll_timeout(), so it requires a sleepable context and lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D29
