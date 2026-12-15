Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 032C8606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcNZFigA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48DA110FD8A;
	Tue, 15 Dec 2026 10:54:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4C9410FD8D
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:54:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B6065415F8;
 Tue, 15 Dec 2026 10:54:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69E261F00936;
 Tue, 15 Dec 2026 10:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797332080;
 bh=osgNsc4z8y1BnqK+K36i/+giCFCBXEfXU6N/qSbUe18=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QcNZFigADXHJEcn788I5qxL/MIymwcnFewbkc/IvKBo3Ua2MHM1S6pGSI1Q3zqJfK
 pruEzgLhCTU5L73whxglAGKP+xG5jsMGqlNfl/Y5mJuq+EJ9qlIMQRjWWpOs2Y6zu7
 d0fMot/kaVVQeazMiOsX6f7xoZ4X6KLVhJcTzwre+UP8n5jwr7oFzyIQ7jvtjGgeyR
 UIGX4UHQVtpC9Z0e16ciFD2Xm/DTKjUXiQ+tjhMAIzHykOPcGcmf6Tw28SdppcFzts
 wFTQy/C0wTiERufH2Krw2L5lhLe8X2i0Z+EU2k/wwU2RMUvuEBuqoTOP66fjrPKaWZ
 JNzND8to04zbA==
Message-ID: <sashiko-outbox-270431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/15] accel: rocket: Reset the NPU before detaching
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-5-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-5-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:54:40 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] accel/rocket: missing Fixes tag for 0810d5ad88a1 in commit
  message
- [Low] accel/rocket: commit subject line split across blank line
--

commit baed1575ca8c8f25013942682dcdf8ceefa6c410
Author: Midgy BALON <midgy971@gmail.com>

> accel: rocket: Reset the NPU before detaching
>
>  the IOMMU on timeout

[Severity: Low]
The subject line is split across a blank line, which truncates the title
in git log and leaves " the IOMMU on timeout" at the start of the commit
body.  Should these be joined onto a single subject line?

> On a job timeout the NPU AXI master can be left wedged with
> outstanding transactions. rocket_reset() detached the IOMMU group
> before resetting the hardware, so iommu_detach_group() ->
> __iommu_group_set_core_domain() asked the rk_iommu to stall and wait
> for the in-flight transactions to drain. They never did, the stall
> request timed out (-ETIMEDOUT) and the IOMMU core WARNed:
>
>   WARNING: drivers/iommu/iommu.c:157 __iommu_group_set_core_domain
>     iommu_detach_group
>     rocket_reset
>     rocket_job_timedout
>
> Assert the core reset first: it quiesces the AXI master so the
> following IOMMU detach completes cleanly. Move the detach after
> rocket_core_reset() and out of the job_lock (it does not touch
> in_flight_job).
>
> Signed-off-by: Midgy BALON <midgy971@gmail.com>

[Severity: Low]
This fixes a timeout-reset bug introduced when rocket_reset() was added.
Should this include:

  Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D4
