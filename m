Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 339EC606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apAD+ROu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E4381121F8;
	Tue, 15 Dec 2026 19:23:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 688CC112237;
 Tue, 15 Dec 2026 19:23:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 518D544710;
 Tue, 15 Dec 2026 19:23:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D25FD1F01565;
 Tue, 15 Dec 2026 19:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797362583;
 bh=JV5o9KMdJ/xrvuVBcrUds29pXrWRt7/60djadFbK0jw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=apAD+ROuFOgxYHAdB798+bKT+i4JGPb7GFXHZIXY0XQeVM+0efEXOeWReTNO/dXMs
 Q8NM6G1vgjK+HcUBcyvFDkIn3yXPk1h/h9Hobp+1Djxt1nY032OHcP6MwW7N0ZG9k/
 Zq57CSuD0+E1lfIS2nS0FOddrFtV6ZOX9T549b3zAgc3zoQt4YqGUibNvVU8gHL/LM
 F4VpE0pVbzMVULa9rbQ0nh/NZeup6RkC4xYb9fcc+s+jlBuZx07dlgVRP7GD1ixa36
 uf4cHmea0btax34f2BZDoOJII1JGe++QX7PIfg+058KUcL8FtmIG8ULowsW2hqvqcg
 igRn5tmJ5L98g==
Message-ID: <sashiko-outbox-271326@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] drm/xe: remove local Makefile header test
To: "Jani Nikula" <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Cc: ryszard.knop@intel.com, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, linux-kbuild@vger.kernel.org
In-Reply-To: <f25563cff43df76e323651127e347a23e3bc68ac.1797275828.git.jani.nikula@intel.com>
References: <cover.1797275828.git.jani.nikula@intel.com>
 <f25563cff43df76e323651127e347a23e3bc68ac.1797275828.git.jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:23:02 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/xe: deleting uses_generated_oob breaks clean driver builds
--

commit 2bfc8601c7de86e721c0db716314de94258cdec7
Author: Jani Nikula <jani.nikula@intel.com>

drm/xe: remove local Makefile header test

This commit removes the local header test rules from
drivers/gpu/drm/xe/Makefile and drops *.hdrtest from
drivers/gpu/drm/xe/.gitignore in favor of kbuild's headercheck target.

> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index 3bfffdf5cbf62..59612b703e857 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -386,22 +386,3 @@ obj-$(CONFIG_DRM_XE_KUNIT_TEST) +=3D tests/

[ ... ]

> -uses_generated_oob :=3D $(addprefix $(obj)/, $(xe-y))
> -$(uses_generated_oob): $(obj)/generated/xe_wa_oob.h $(obj)/generated/xe_=
device_wa_oob.h

[Severity: High]
Does removing uses_generated_oob break clean builds of xe?

These two lines are the only dependency rules connecting xe-y objects to
generated/xe_wa_oob.h and generated/xe_device_wa_oob.h.  Without them, a
clean build never runs xe_gen_wa_oob before compiling xe_device.c, failing
with a missing header error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797275828.gi=
t.jani.nikula@intel.com?part=3D2
