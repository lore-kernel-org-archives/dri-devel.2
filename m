Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DA5606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 19:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=JeeRI1xB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED38D10EC15;
	Thu, 24 Dec 2026 19:06:19 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BFCE10EC15
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 19:06:13 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xgo8f-0005Z2-IF; Thu, 24 Dec 2026 14:06:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
 From; bh=G2lRPGir/7zo/5C4cJ1rySpB9W+KLvSOaKdXB3qQHRI=; b=JeeRI1xBAI3fE83DXM4i
 MXMjWdCOwb0wNfkOmqui8+8SPL8hqHtSdFSJeJoC+cyKT3jy/o+y5pn7uJ7Vtwg4yyIf31n3ZaFKj
 otpmrvZvNk+wP4eXM4wAnQyoGRM9DQ6G7zh9ihC5ZJzEnvwb5SV00iF7bbNXT5vrIU7GI0xptRYpW
 LAKmuAdnztsV6XMVQSxeVrdKFr+6dooDJWhPyaRm7JOUI8BIykp/sqXPJcWEel34zFybRwyH+sSCT
 w/CVtSxBwG/L6tzaC8BfX4K36klIA4l4hZbOvTDito1kHmVpKuHLu8DqUjpNJk0KBSHuxviDnRfMm
 O51pudo82tJaSg==;
From: Anush V <j@gnu.org>
To: John Mehawej <john.mehawej@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,  Maxime Ripard
 <mripard@kernel.org>,  Thomas Zimmermann <tzimmermann@suse.de>,  Helge
 Deller <deller@gmx.de>,  David Airlie <airlied@gmail.com>,  Simona Vetter
 <simona@ffwll.ch>,  Rob Clark <robin.clark@oss.qualcomm.com>,  Scott Wells
 <gscottwells@protonmail.com>,  dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/3] drm/fb-helper: Keep blanked outputs off across
 restores and pans
In-Reply-To: <CAEdMny6Uonw-scd-vHecywKqhJYrD2tp4T9PerxumzyE7PtWcw@mail.gmail.com>
Date: Fri, 25 Dec 2026 00:28:42 +0530
Message-ID: <87cxqqbj4t.fsf@gnu.org>
References: <CAEdMny6Uonw-scd-vHecywKqhJYrD2tp4T9PerxumzyE7PtWcw@mail.gmail.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: John Mehawej <john.mehawej@gmail.com>
> Date: Mon, 21 Dec 2026 11:29:23 -0600
>
> I tested the v4 version of this series, backported to 6.18, on real
> hardware.
[...]
> I have not tested the v5 split itself, including the
> fbcon blank-state patch and the oops_in_progress check.

Thank you for testing on i915. Patch 2 preserves the last close
behavior you tested. I=E2=80=99ll carry your Tested-by there and note in the
cover letter that you tested v4 on 6.18.68.

> One request: please consider Cc: stable.

I=E2=80=99ll tag all three patches for stable. Patch 2 needs patch 1, and
patch 3 needs patch 2. A backport to 6.18 needs adjustments beyond
the file moves.

Regards,
Anush Veeranala
