Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8C9606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 01:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5Kc1TmI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EA0810F299;
	Tue, 29 Dec 2026 01:41:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B604310F299
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 01:41:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F29EF60A78;
 Tue, 29 Dec 2026 01:41:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 819E31F000DA;
 Tue, 29 Dec 2026 01:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798508500;
 bh=ufjPZNsAlz9mk35ZaJiK+63CL7DSm47k0c/iOtRk3nM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=M5Kc1TmIJVLst+WwDB670J13br6igskrHw/ExF2QdDcpBe+2udGioBGqugGPfBJp/
 m091h/b7wavX8qocqbO+zrgdW7TxhovT3fuR5CAwaC/09vv3ZpEMIMPy6977i5VMMt
 GVt/8+gdRPX6l1/9rvw4vB5/XEPAd1UZUWH9BfYx7VE44FxYHozYgleovf+gtDLnSi
 iJrGIQyyIZGjYmoXjfO/QE3hz7amvBgntN3bVvogGwKhuZdjtWSKpoftquqI4jIT3X
 YSbTs8E2rPzxwHVNJKNEtL6/d+dIdvfvBbHyR+53zJpkl3J/wKQUzk5lUJzm+VfbvE
 +IiLeiS1J6akA==
Message-ID: <sashiko-outbox-291043@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] remoteproc: qcom_q6v5_pas: get_rsc_table is
 optional with iommu passthrough
To: "Chia-I Wu" <olvaffe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-remoteproc@vger.kernel.org
In-Reply-To: <20261228-mica-adsp-v2-5-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-5-4605bb83dce9@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 01:41:40 +0000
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
- [Medium] firmware: qcom: TOCTOU race on ops_ptr in
  qcom_pas_is_get_rsc_table_available()
--

commit 3b662d18b742411295ce3b840eda89c7f44214dc
Author: Chia-I Wu <olvaffe@gmail.com>

remoteproc: qcom_q6v5_pas: get_rsc_table is optional with iommu passthrough

This commit allows qcom_pas_probe() to succeed without PAS get_rsc_table
support when the device's IOMMU domain is IOMMU_DOMAIN_IDENTITY, clearing
rproc->has_iommu while keeping use_tzmem enabled.

> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom=
_q6v5_pas.c
> index 50c454ba466f5..a54a5fe11afad 100644
> --- a/drivers/remoteproc/qcom_q6v5_pas.c
> +++ b/drivers/remoteproc/qcom_q6v5_pas.c
> @@ -953,8 +953,15 @@ static int qcom_pas_probe(struct platform_device *pd=
ev)
> =20
>  	if (rproc->has_iommu) {
>  		if (!qcom_pas_is_get_rsc_table_available()) {

[Severity: Medium]
Can qcom_pas_is_get_rsc_table_available() race with concurrent ops_ptr
unregistration and dereference a NULL or unmapped pointer?

qcom_pas_is_get_rsc_table_available() reads ops_ptr without READ_ONCE(),
smp_load_acquire(), RCU, or any lock or module reference:

drivers/firmware/qcom/qcom_pas.c:qcom_pas_is_get_rsc_table_available() {
	return ops_ptr && ops_ptr->get_rsc_table;
}

Because optee_pas_tee_driver is a removable module, unbinding or unloading
qcom_pas_tee runs qcom_pas_tee_remove() -> qcom_pas_ops_unregister(),
which clears ops_ptr with smp_store_release(&ops_ptr, NULL) without
waiting for active readers:

CPU0                               CPU1
qcom_pas_probe()
  qcom_pas_is_get_rsc_table_available()
    load ops_ptr (non-NULL)
                                   qcom_pas_tee_remove()
                                     qcom_pas_ops_unregister()
                                       smp_store_release(&ops_ptr, NULL)
                                   module unload unmaps qcom_pas_ops_tee
    read ops_ptr->get_rsc_table  <-- invalid read of unmapped memory

If qcom_pas_tee unloads before the dereference, CPU0 reads unmapped module
memory.  If the compiler emits two plain loads of ops_ptr, CPU0 can also
hit a NULL pointer dereference when the second load observes NULL.

Protecting ops_ptr readers with RCU (or a lock) and synchronizing in
qcom_pas_ops_unregister() would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mica-adsp-=
v2-0-4605bb83dce9@gmail.com?part=3D5
