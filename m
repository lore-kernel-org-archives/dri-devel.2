Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C4A606A337
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbSzD3go
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D016A1139E7;
	Fri, 18 Dec 2026 18:46:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CB371139E7
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:46:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7175860A6F;
 Fri, 18 Dec 2026 18:46:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 173F91F000D9;
 Fri, 18 Dec 2026 18:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797619589;
 bh=fq1jCxtbuXUOeMRgxMhiisDZRoipMeFYR13rZiJeu0o=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kbSzD3goR7p0kDcjtb+G/wdeG/ka6cDbwDKQtL6d4t1GOoqPG2RLC1MdpMLvZ0kMM
 1RmfgFufkTiJumyDvnrCu/wd307B69i0RKKnJCgE+rRITtaz9AJcPusQ2Q1qqtpVpV
 07VgMU2AsByFtyMimkhwP8KlaOBSLMmdQODNdysXMzi/ffRxACN+lk9q3k9g77+kC2
 WnBJXAjJ7mUI25P2Vz6fFOyAjRVsgGIzRR+IhkLRfYIDCdvhBn9onc5RXsQoBmBwOe
 gC2HXLI3Tk/r1Z451YcgQz7n1yqjnuf34/yulK3Owd/3tAPHkeFtCV212EOLEkHRqE
 Wu6a8ozZJMyjg==
Message-ID: <sashiko-outbox-278443@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 14/42] drm/vkms: Use enabled/disabled instead of 1/0
 for debug
To: "Louis Chauvet" <louis.chauvet@bootlin.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-all-config-v8-14-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-14-009c1c59b71a@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:46:28 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/vkms: commit message contradicts diff and duplicates
  c59071b63b57c
--

commit 7e83560403d11ce68024a219e0b58474ae3079ff
Author: Louis Chauvet <louis.chauvet@bootlin.com>

> drm/vkms: Use enabled/disabled instead of 1/0 for debug
>
> Debug information are mainly read by human, so display human
> readable values.
>
> Reviewed-by: Jos=C3=A9 Exp=C3=B3sito <jose.exposito@redhat.com>
> Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>

[Severity: Low]
Does this commit message match the diff?

The diff only adds #include <linux/string_choices.h> to
drivers/gpu/drm/vkms/vkms_config.c.  The conversion in vkms_config_show()
to str_enabled_disabled() is already in the tree from commit c59071b63b57
("drm/vkms: Use enabled/disabled instead of 1/0 for debug").

If the intent is to add the missing direct include for
str_enabled_disabled(), the subject and commit message should describe
that change instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-all-c=
onfig-v8-0-009c1c59b71a@bootlin.com?part=3D14
