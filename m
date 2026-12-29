Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E318D606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MsskYtbL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4AE7810F544;
	Tue, 29 Dec 2026 10:39:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19E2710EB7B;
 Tue, 29 Dec 2026 10:39:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 92CDA60CD5;
 Tue, 29 Dec 2026 10:39:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2739C1F000D9;
 Tue, 29 Dec 2026 10:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798540759;
 bh=wS4nplNVZUa1dI6VTjfp3U14aV2WyfeIognrRUkTCiQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MsskYtbLVksaaRDay+H5bQ/0rfGX2qGvKPMC4guaxtaEGNccGRyVANzcIPJdAtwk5
 j0mu91Pt10S5R0+tfeVouzDM1luLrPDLuiX6fFyTk8kTe0zdSphMqL5vnEhrmhoJcG
 wmr0CtRgkjG0m6fkdJzn4E2iX8pecJ6mmSHkcW+7uJFeVWuZ0EJMmKmuM+ws02MN0g
 m4umget90FcT4JWs6O7m5fqWj3WlQ8/hDP+6x9za/21KSU36j/NEav+mKBEt/b8gxR
 JXnJo+6PwZctKR1MzdfQdw3lcQtqKp7h1pv/iNotfDLVmdJI42AG8R+LK/qdmBG0YV
 h+t2IES82JgVQ==
Message-ID: <sashiko-outbox-291371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 09/19] drm/i915/dp: Account for the symbol TG in the
 MST BW calculations
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v9-9-b7226080d648@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v9-9-b7226080d648@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 10:39:18 +0000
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/dp: commit message falsely claims MST mode validation
  changes
--

commit aa08a35f2c227bd33375caf0859f08f69183be76
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Account for the symbol TG in the MST BW calculations

This commit updates intel_dp_mtp_tu_compute_config() to account for the
symbol based timing generator when computing MST bandwidth parameters, TU,
and PBN values, rejecting candidates whose LL symbol timings or effective
data rate do not fit.

> With the symbol based timing generator the BW of an MST stream is also
> calculated from the effective bpp of the LL symbol timings, for the TU
> of the local link and for the PBN of the payload. Do this in the MST TU
> computation, rejecting the bpp candidates whose LL symbol timings don't
> fit the timing generator, and in the MST mode validation.

[Severity: Low]
Does this commit actually modify MST mode validation?

mst_connector_mode_valid_ctx() is untouched here and already handles the
symbol TG via intel_dp_stream_link_required() from earlier commits
"drm/i915/dp: Pass the stream timings to the BW calculations" and
"drm/i915/dp: Account for the symbol TG in the SST BW calculations".

Dropping "and in the MST mode validation" would keep the commit message
aligned with the diff.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-vlk-64036-=
dp-symbol-tg-v9-0-b7226080d648@intel.com?part=3D9
