Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC48606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obZj0Q+V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A2F110E884;
	Fri, 25 Dec 2026 23:37:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3FDDE10E884
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:37:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 263174322D;
 Fri, 25 Dec 2026 23:37:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0FFB1F000D9;
 Fri, 25 Dec 2026 23:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798241838;
 bh=ApGnsWGwqOja3dpSl3+adVPuXsC3tZw0YztoERAca/Q=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=obZj0Q+VntKVNi5VkaoZnTy0saenKidC+Czwi4o+uy/N0EACZvh4KFQPt8qOAasjA
 TvCzqeg/yKZiywg5Nz51Lr6QuYHhuuxOq+3A2ylVZpQQpfUk36dzUJ5moZMjZqDsFI
 Dyl/s/edQZyg21KnpISriElIAuSC4q0nTyS8SsPEx/PW2w9b8kFbzkUHfRXsmlmzOT
 pFL4C1PAAGBhhcwcEG3wPgaWb/c9uxojrw2vZXWBabMQgFMj6Qo4umKA7l9Ajzwrs0
 p+kj3TwPwMQlOFdoFTxkXtg5CJOC5WP3KzLOC218Nh3zTOP/j/2iNrjQanKws7fsxC
 nm7PAyWM4C/NQ==
Message-ID: <sashiko-outbox-288521@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/5] drm/msm/dp: synchronize HPD IRQ before runtime
 PM put in hpd_disable
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225232445.23102-6-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
 <20261225232445.23102-6-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:37:17 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/dp: relaxed readback in msm_dp_aux_hpd_intr_disable()
  lacks barrier
--

commit 35937aced69d638c439da49ecaf9f12b21ff2084
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

drm/msm/dp: synchronize HPD IRQ before runtime PM put in hpd_disable

This commit masks HPD interrupts with a readback flush and calls
synchronize_irq() in msm_dp_bridge_hpd_disable() before disabling the HPD
block and dropping the runtime PM reference.

> diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_=
aux.c
> index 2c0bc719a221a..0fde8bbef3810 100644
> --- a/drivers/gpu/drm/msm/dp/dp_aux.c
> +++ b/drivers/gpu/drm/msm/dp/dp_aux.c
> @@ -650,6 +650,8 @@ void msm_dp_aux_hpd_intr_disable(struct drm_dp_aux *m=
sm_dp_aux)
>  	reg &=3D ~DP_DP_HPD_INT_MASK;
>  	msm_dp_write_aux(aux, REG_DP_DP_HPD_INT_MASK,
>  		     reg & DP_DP_HPD_INT_MASK);
> +	/* Flush posted write before callers synchronize_irq() */
> +	msm_dp_read_aux(aux, REG_DP_DP_HPD_INT_MASK);

[Severity: Medium]
Does msm_dp_read_aux() actually order the posted write before
synchronize_irq()?

msm_dp_read_aux() uses readl_relaxed(), which omits the post-read IO barrier
provided by readl().  With the return value discarded, the CPU can sample
IRQ and thread state in synchronize_irq() before the REG_DP_DP_HPD_INT_MASK
readback completes.

An incoming HPD interrupt can still wake msm_dp_display_irq_thread() after
synchronize_irq() returns in msm_dp_bridge_hpd_disable(), re-exposing the
pm_runtime_put_sync() / disable_irq() deadlock.  Using readl() directly
(or an ordered helper) for the readback would enforce the ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225232445.2310=
2-1-gianfranco.mariotti94@gmail.com?part=3D5
