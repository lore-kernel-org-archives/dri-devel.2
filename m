Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D76606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofP2+xrB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30EFA10E039;
	Thu, 10 Dec 2026 19:26:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03D5710EDA9
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:26:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A98CD60E88;
 Thu, 10 Dec 2026 19:26:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4436E1F0092B;
 Thu, 10 Dec 2026 19:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796930808;
 bh=FjXhFbvfumQ2peqCNsxh655un0Kyh7hzGoPHE7KqhNQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ofP2+xrBXZLjkMVGRgMvyJw4anLcXyOf2zeEROoPRykPM7RPePaihV+BkjwTbDFX1
 Bgo6N9xqO2F1krYH5sPeEypzDzPvxHRfSfuCMgDM/NxO781eETkIJjPBpu5tKETANy
 mKVf90VP0vpXgu5KR9Z3KtXMPFgmGB/9BdZB41QSfD0NQKav2QY20koTnzZnMQRDrV
 dtLt34bV4+r6s6kLETGxghYkJx22aU57zUAcn496NS/nYtATQiV9JI5cgV13zwenOX
 d9VPQZtvm/USv3XEBsHAJFLNk6qHTFON0xqSuq52+OEM1e22rIx9/1dIrJaC3fTllt
 nvXJmiX580F2A==
Message-ID: <sashiko-outbox-261918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/9] firmware: qcom: pas: add qcom_pas_context_init()
 for pre-allocated context
To: "Mukesh Ojha" <mukesh.ojha@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:26:47 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] firmware: qcom: pas: stale kernel-doc in
  qcom_pas_prepare_and_auth_reset()
--

commit ef31c7196328bc6216ce5c3d687127e50fa69376
Author: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>

firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated context

This commit adds qcom_pas_context_init() to initialize a caller-provided
struct qcom_pas_context in place, updates devm_qcom_pas_context_alloc()
to call it, and updates the qcom_mdt_pas_load() kernel-doc accordingly.

> diff --git a/drivers/soc/qcom/mdt_loader.c b/drivers/soc/qcom/mdt_loader.c
> index 0d55e9e0af3f0..c6ec67e1da09e 100644
> --- a/drivers/soc/qcom/mdt_loader.c
> +++ b/drivers/soc/qcom/mdt_loader.c
> @@ -476,8 +476,8 @@ EXPORT_SYMBOL_GPL(qcom_mdt_load);
>   * firmware segments (e.g., .bXX files). Authentication of the segments =
done
>   * by a separate call.
>   *
> - * The PAS context must be initialized using devm_qcom_pas_context_alloc=
()
> - * prior to invoking this function.
> + * The PAS context must be initialized using qcom_pas_context_init() or
> + * devm_qcom_pas_context_alloc() prior to invoking this function.
>   *
>   * @ctx:        Pointer to the PAS (Peripheral Authentication Service) c=
ontext
>   * @fw:         Firmware object representing the .mdt file

[Severity: Low]
Should the kernel-doc for qcom_pas_prepare_and_auth_reset() in
drivers/firmware/qcom/qcom_pas.c also be updated to mention
qcom_pas_context_init()?  Its @ctx description still says "Context saved
during call to devm_qcom_pas_context_alloc()", which contradicts the
updated PAS API for callers using qcom_pas_context_init().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209192451.2978=
605-1-mukesh.ojha@oss.qualcomm.com?part=3D1
