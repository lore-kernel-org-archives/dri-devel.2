Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F20606A330
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqbvrdgp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BA22112DE4;
	Fri,  4 Dec 2026 09:33:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ECFA9112DE4;
 Fri,  4 Dec 2026 09:33:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6FE1A600DA;
 Fri,  4 Dec 2026 09:33:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08E261F00897;
 Fri,  4 Dec 2026 09:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796376783;
 bh=uSZke/105rgYbaunaHVCX7AjvPp0oMr0m2qpPLr0cKQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gqbvrdgpnHWkFnEDq/u9bV+jLYtM4wVLk/PtetGtRnR+K8GaOwDSXLLBURG552Ndf
 5RbdDY3fFJLs6TUvQDEjRoQwTi6PjL3h7sGwOf9LgQ7V0jtGAhUCUV0h4pPCZL2lH+
 pzUHRFWUU9se1b2Jd72YY6F1zHjdEp9CZaDoA7l8iZ1YubMahMgqZUxLec+3uY6f/s
 2BFeoN/2z80WkVZbB0tkw/eKfeL6HjbCJS98fPQsFiniEza1wLgOOHKSwZVQ0euSyr
 8bAIUga0dfHCZsLhS8YBBkqS5o+ULSw9YdnnDGXKPH0jd/LPab4EZ9ozIvPvNp+Slp
 CwCd85YfukhVA==
Message-ID: <sashiko-outbox-249514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 08/15] drm/i915/dp: Clamp PCON DSC bpp to the FRL
 link bandwidth
To: "Ankit Nautiyal" <ankit.k.nautiyal@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261204085746.391918-9-ankit.k.nautiyal@intel.com>
References: <20261204085746.391918-1-ankit.k.nautiyal@intel.com>
 <20261204085746.391918-9-ankit.k.nautiyal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 09:33:02 +0000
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/hdmi: commit subject mismatches
  intel_hdmi_dsc_get_bpp() change
--

commit 8b4e22eb1e4b64b0b98e7622e004d1fabc6aaaef
Author: Ankit Nautiyal <ankit.k.nautiyal@intel.com>

drm/i915/dp: Clamp PCON DSC bpp to the FRL link bandwidth

This commit adds an optional max_link_dsc_bpp parameter to
intel_hdmi_dsc_get_bpp() to cap the selected DSC bpp, while updating the
caller in intel_dp_pcon_dsc_enc_bpp() to pass 0 for now.

> drm/i915/dp: Clamp PCON DSC bpp to the FRL link bandwidth

[Severity: Low]
Should the commit subject reflect that this patch only adds the
max_link_dsc_bpp parameter to intel_hdmi_dsc_get_bpp()?

Nothing in this commit computes or references FRL link bandwidth, and
intel_dp_pcon_dsc_enc_bpp() passes 0 so runtime behavior is unchanged.
Something like "drm/i915/hdmi: Add max_link_dsc_bpp parameter to
intel_hdmi_dsc_get_bpp()" would match the code changes and avoid
misleading readers of git log or bisectors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204085746.3919=
18-1-ankit.k.nautiyal@intel.com?part=3D8
