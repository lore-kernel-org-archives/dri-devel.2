Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B88D606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5bi6nzU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6476610E86F;
	Wed,  9 Dec 2026 22:53:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D96BD10E300;
 Wed,  9 Dec 2026 22:53:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 92E9640C29;
 Wed,  9 Dec 2026 22:53:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 220751F0092B;
 Wed,  9 Dec 2026 22:53:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796856828;
 bh=OmO72CJUawtHHSORGfwOV76mC9KzubCA2JuPQit8QJA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=R5bi6nzUA/PbzJq+pLIufc7qlTQKqGQnL/Z+sOY/rRbPrSF+HMBskuMyiJrXh/nij
 Vbc0IhiyE3IudYbLkqMURs5fftV3fQ7/q3djUojlVmU/CBfhv2pBsCnlKb6MaP9kfN
 TStzaOWs37y7fMsz1isUK+rWnBrqw3ECuHsbAPfIQ9ph3Uj1/6MjzHccQpcDVh+fMm
 0D9yXMIUXSlRa5urfTIBbhHWy3cFqE/ePjmmhNKUvP0dAt86ozqW2iqae7EO7YLBhw
 cOuwUchILEBKgc1xFFvzU4R+8DG4/G8FoWqYxCQGW4b4EBYintbj0wAYTy+449izRj
 G25Zk4LSOY5mA==
Message-ID: <sashiko-outbox-259827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] drm/xe: Add query for the applied workarounds
To: "Rodrigo Vivi" <rodrigo.vivi@intel.com>, intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <b6933d465869f7d6b6d989dd801eaad7492a7ecb.1796855765.git.rodrigo.vivi@intel.com>
References: <cover.1796855765.git.rodrigo.vivi@intel.com>
 <b6933d465869f7d6b6d989dd801eaad7492a7ecb.1796855765.git.rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 22:53:46 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: collect_ids() reports skipped runtime-gated OOB WAs
  as applied
- [Medium] drm/xe: collect_ids() reports PF-only OOB workarounds on
  SR-IOV VFs
--

commit 01e15b06cbfb39828808165e6b974d2add68117a
Author: Rodrigo Vivi <rodrigo.vivi@intel.com>

drm/xe: Add query for the applied workarounds

This commit adds the DRM_XE_DEVICE_QUERY_WORKAROUNDS device query to
expose sorted workaround IDs collected at probe time from the active
workaround bitmaps.

> diff --git a/drivers/gpu/drm/xe/xe_wa.c b/drivers/gpu/drm/xe/xe_wa.c
> index ff0d976afcb88..cf55ce8fc52b1 100644
> --- a/drivers/gpu/drm/xe/xe_wa.c
> +++ b/drivers/gpu/drm/xe/xe_wa.c

[ ... ]

> @@ -1021,6 +1023,88 @@ int xe_wa_gt_dump(struct xe_gt *gt, struct drm_pri=
nter *p)

[ ... ]

> +static size_t collect_ids(struct xe_device *xe, u64 *ids)
> +{
> +	struct xe_gt *gt;
> +	size_t idx, n =3D 0;
> +	u8 id;
> +
> +	for_each_set_bit(idx, xe->wa_active.oob, device_oob_was.n_entries)
> +		n =3D add_ids(ids, n, device_oob_was.entries[idx].name);
> +
> +	for_each_gt(gt, xe, id) {
> +		for_each_set_bit(idx, gt->wa_active.gt, gt_was.n_entries)
> +			n =3D add_ids(ids, n, gt_was.entries[idx].name);
> +		for_each_set_bit(idx, gt->wa_active.engine, engine_was.n_entries)
> +			n =3D add_ids(ids, n, engine_was.entries[idx].name);
> +		for_each_set_bit(idx, gt->wa_active.lrc, lrc_was.n_entries)
> +			n =3D add_ids(ids, n, lrc_was.entries[idx].name);
> +		for_each_set_bit(idx, gt->wa_active.oob, oob_was.n_entries)
> +			n =3D add_ids(ids, n, oob_was.entries[idx].name);
> +		for_each_set_bit(idx, gt->wa_active.whitelist, register_whitelist.n_en=
tries)
> +			n =3D add_ids(ids, n, register_whitelist.entries[idx].name);
> +	}
> +
> +	return n;
> +}

[Severity: Medium]
Does collect_ids() report OOB workarounds that were skipped at runtime?

xe_wa_oob.rules only evaluates static IP and stepping rules, while call
sites gate application on runtime checks without clearing
gt->wa_active.oob.  For example, guc_waklv_init() skips eight OOB
workarounds when GuC firmware is too old (e.g. 14028597154 needs 70.81).

Similarly, xe_guc_init() only applies 14028709524 on SR-IOV VFs even
though the rule matches bare-metal and PF devices too.  Userspace
querying DRM_XE_DEVICE_QUERY_WORKAROUNDS therefore receives false
positives marked DRM_XE_WORKAROUND_FLAG_KMD, including GuC WA KLVs.

[ ... ]

> diff --git a/include/uapi/drm/xe_drm.h b/include/uapi/drm/xe_drm.h
> index 578f0c1eb43e8..1eab7f5e2cc7d 100644
> --- a/include/uapi/drm/xe_drm.h
> +++ b/include/uapi/drm/xe_drm.h

[ ... ]

> @@ -2182,6 +2184,49 @@ struct drm_xe_query_eu_stall {

[ ... ]

> +/**
> + * struct drm_xe_query_workarounds - List of workarounds applied on the =
device
> + *
> + * If a query is made with a struct drm_xe_device_query where .query
> + * is equal to %DRM_XE_DEVICE_QUERY_WORKAROUNDS, then the reply uses
> + * struct drm_xe_query_workarounds in .data.
> + *
> + * Some workarounds are split between the kernel and userspace. This lis=
ts
> + * the workarounds applied below userspace and who applies each of them.
> + *
> + * On a SR-IOV VF, the workarounds applied by the PF driver are not list=
ed.
> + */

[Severity: Medium]
Does this hold for device and GT OOB workarounds on an SR-IOV VF?

Unlike xe_rtp_process_to_sr(), xe_wa_process_device_oob() and
xe_wa_process_gt_oob() call xe_rtp_process() without checking
IS_SRIOV_VF(), and xe_wa_process_device_oob() runs in
xe_info_init_early() before xe_sriov_probe_early() detects VF mode.

PF-only OOB workarounds are instead skipped at their call sites while
their bits remain set in wa_active.oob, such as 22010954014 and
14028586678 in xe_wa_apply_tile_workarounds() or the GuC ADS workarounds
skipped when xe_guc_init() returns early on VFs.

Because collect_ids() includes every set bit in xe->wa_active.oob and
gt->wa_active.oob, DRM_XE_DEVICE_QUERY_WORKAROUNDS reports these
unapplied PF-only workarounds to VF userspace with
DRM_XE_WORKAROUND_FLAG_KMD.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796855765.gi=
t.rodrigo.vivi@intel.com?part=3D2
