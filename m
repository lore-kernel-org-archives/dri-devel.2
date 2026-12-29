Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307FC606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 01:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UutRIgfT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6643910EB20;
	Tue, 29 Dec 2026 01:45:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E05B910EB20
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 01:45:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 89B63438F0;
 Tue, 29 Dec 2026 01:45:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42A621F000DA;
 Tue, 29 Dec 2026 01:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798508720;
 bh=y96Oc8vmWUXooag1Bs3v/LzEGeoKM6HRBMEJunvSnrA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=UutRIgfTsWVODCIb8OS0fesf7B3JkrC7grgom3g3A5fcE1rwIcMZA+FaEsR/F7pgI
 onevRYdOccc3ESDbKnRFOtD3wJBW/89K8KmM+thbelJfIt6uWXz6YS/52svkAMsIOJ
 IfC9iVlhHSqGQGrPNcwFBLRN2AlGsq5ZkI6XxynJHGFQ7gEAGsuOSfYGIJPN8kzXd5
 HvCUsO58MsO8vy4J5xRcePNnwBvMTgplfBiVKWNPcCD3HS8J8oYAUGpgHfA+sssMPN
 5S4kkI42xFznH5OOT/nbsQcQbFoLD5rw2FAz4kmB1gtsHZpeixIIHnc1QqKrX8NX26
 ZN5P0uJMTU4ZA==
Message-ID: <sashiko-outbox-291045@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] firmware: qcom: make PAS get_rsc_table optional
To: "Chia-I Wu" <olvaffe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-remoteproc@vger.kernel.org
In-Reply-To: <20261228-mica-adsp-v2-1-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-1-4605bb83dce9@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 01:45:19 +0000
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
- [Medium] firmware: qcom: racy ops_ptr load in
  qcom_pas_is_get_rsc_table_available()
--

commit ea75a01f58d9886e117a0f3071c9b0f9be8cb6e9
Author: Chia-I Wu <olvaffe@gmail.com>

firmware: qcom: make PAS get_rsc_table optional

This commit makes qcom_pas_ops.get_rsc_table optional, adds
qcom_pas_is_get_rsc_table_available() to query whether the active PAS
backend provides it, and exports qcom_scm_is_pas_get_rsc_table_available()
for arm-smmu-qcom.

> diff --git a/drivers/firmware/qcom/qcom_pas.c b/drivers/firmware/qcom/qco=
m_pas.c
> index 7fb3eae7cedd6..ebf3df9821e72 100644
> --- a/drivers/firmware/qcom/qcom_pas.c
> +++ b/drivers/firmware/qcom/qcom_pas.c

[ ... ]

> @@ -327,6 +329,19 @@ bool qcom_pas_is_available(void)
>  }
>  EXPORT_SYMBOL_GPL(qcom_pas_is_available);
> =20
> +/**
> + * qcom_pas_is_get_rsc_table_available() - Check if PAS resource table
> + *					   retrieval is available
> + *
> + * Return: true if qcom_pas_get_rsc_table() is supported by the active P=
AS
> + * backend, otherwise false.
> + */
> +bool qcom_pas_is_get_rsc_table_available(void)
> +{
> +	return ops_ptr && ops_ptr->get_rsc_table;
> +}
> +EXPORT_SYMBOL_GPL(qcom_pas_is_get_rsc_table_available);

[Severity: Medium]
Can the unmarked loads of ops_ptr race with qcom_pas_ops_unregister() and
cause a NULL pointer dereference?

qcom_pas_tee_remove() calls qcom_pas_ops_unregister() on unbind or module
unload, which clears ops_ptr with smp_store_release(&ops_ptr, NULL).
Without snapshotting ops_ptr into a local variable, the compiler can load
ops_ptr for the non-NULL check and reload it as NULL when dereferencing
ops_ptr->get_rsc_table:

CPU0                                CPU1
qcom_pas_is_get_rsc_table_available()
  if (ops_ptr)  /* non-NULL */
                                    qcom_pas_tee_remove()
                                      qcom_pas_ops_unregister()
                                        smp_store_release(&ops_ptr, NULL)
  ops_ptr->get_rsc_table  <-- NULL pointer dereference

Separately, qcom_scm_probe() sets qcom_pas_ops_scm.get_rsc_table right
before qcom_pas_ops_register() publishes ops_ptr via smp_store_release(),
so a plain load also misses the pairing acquire barrier if a caller invokes
this helper without a prior qcom_pas_is_available().  Loading ops_ptr once
with smp_load_acquire(&ops_ptr) into a local pointer avoids both the data
race and the double-load dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mica-adsp-=
v2-0-4605bb83dce9@gmail.com?part=3D1
