Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12EE606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 01:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4wyt6gj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3889B10F2A6;
	Tue, 29 Dec 2026 01:43:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52F5310EB20
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 01:43:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 42F7E6020B;
 Tue, 29 Dec 2026 01:43:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAC3C1F000D9;
 Tue, 29 Dec 2026 01:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798508597;
 bh=BdCmvFXmJUg7Oa3ylkqr2jqFaDTs7073bbfYCJYfoyA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=M4wyt6gjKd6/JFq/s4eUKvq+4XdB/VjB9554SKowZInZvTYNYXcZlrMNdT/YdVMm7
 cKyIMwUOJHTQQtwQgNxiCxpgrqjdwMaiBd+1Z+6k6n8l0wEjOfAyOpmpKNflI545fC
 yBNPfosRtpSABjNtzEkghlKqytu1j/+oEg6zwB1yqpcCHQvE0e+pDEcsNGzF5kcwzl
 0KoH0fcAYK6W7EX4szAXRMQT4yCnzK+C6VEbW9ySz2Xm55B3/Gs/Qi6qs6aZ3kLh/J
 vBG0+L5tO8xajZEKmoKjWlyXi02FLv+qW0wfiJ0/Exh9arJnzSh+BT+OxE379HxrCg
 AzgAePhFoJsoQ==
Message-ID: <sashiko-outbox-291044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] remoteproc: qcom_q6v5_pas: fail early without
 get_rsc_table
To: "Chia-I Wu" <olvaffe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-remoteproc@vger.kernel.org
In-Reply-To: <20261228-mica-adsp-v2-4-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-4-4605bb83dce9@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 01:43:16 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] firmware: qcom: racy ops_ptr load and probe TOCTOU for
  get_rsc_table
--

commit e246c35229d9269615e4c1e919b395168c8665a2
Author: Chia-I Wu <olvaffe@gmail.com>

remoteproc: qcom_q6v5_pas: fail early without get_rsc_table

This commit checks qcom_pas_is_get_rsc_table_available() during
qcom_pas_probe() when rproc->has_iommu is set, returning -EOPNOTSUPP
early if unavailable, and caches the use_tzmem flag in a local variable.

> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom=
_q6v5_pas.c
> index ff2483529d739..50c454ba466f5 100644
> --- a/drivers/remoteproc/qcom_q6v5_pas.c
> +++ b/drivers/remoteproc/qcom_q6v5_pas.c

[ ... ]

> @@ -948,6 +949,17 @@ static int qcom_pas_probe(struct platform_device *pd=
ev)
>  	}
> =20
>  	rproc->has_iommu =3D of_property_present(pdev->dev.of_node, "iommus");
> +	use_tzmem =3D desc->needs_tzmem;
> +
> +	if (rproc->has_iommu) {
> +		if (!qcom_pas_is_get_rsc_table_available()) {
> +			dev_err(&pdev->dev, "PAS get_rsc_table required\n");
> +			return -EOPNOTSUPP;
> +		}
> +
> +		use_tzmem =3D true;
> +	}

[Severity: Medium]
Can this call to qcom_pas_is_get_rsc_table_available() race with
qcom_pas_ops_unregister() and dereference a NULL ops_ptr or fail probe
with the wrong error?

drivers/firmware/qcom/qcom_pas.c:qcom_pas_is_get_rsc_table_available() {
	return ops_ptr && ops_ptr->get_rsc_table;
}

Unlike qcom_pas_is_available(), this helper reads ops_ptr twice with
plain loads instead of loading it once via smp_load_acquire(&ops_ptr):

CPU0                                    CPU1
qcom_pas_probe()
  qcom_pas_is_available()
  ...
  qcom_pas_is_get_rsc_table_available()
    ops_ptr !=3D NULL
                                        qcom_pas_tee_remove()
                                          qcom_pas_ops_unregister()
                                            smp_store_release(&ops_ptr, NUL=
L)
    ops_ptr->get_rsc_table              <-- NULL pointer dereference

If the compiler reloads ops_ptr across a concurrent unbind or unload of
qcom_pas_tee, ops_ptr->get_rsc_table dereferences NULL, and the plain
load is a data race against smp_store_release(&ops_ptr, ...).

The missing smp_load_acquire(&ops_ptr) also leaves ops_ptr->get_rsc_table
unpaired with smp_store_release() in qcom_pas_ops_register(), which runs
right after qcom_scm_probe() assigns qcom_pas_ops_scm.get_rsc_table.

Finally, if qcom_pas_ops_unregister() completes between
qcom_pas_is_available() and qcom_pas_is_get_rsc_table_available(), the
helper returns false for a NULL ops_ptr, causing qcom_pas_probe() to fail
permanently with -EOPNOTSUPP instead of returning -EPROBE_DEFER.

Loading ops_ptr once via smp_load_acquire(&ops_ptr) into a local pointer
and distinguishing an unregistered backend (-EPROBE_DEFER) from a missing
get_rsc_table callback (-EOPNOTSUPP) would address these races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mica-adsp-=
v2-0-4605bb83dce9@gmail.com?part=3D4
