Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C24606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=ld5QjEp4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 408C110E1A5;
	Sat, 26 Dec 2026 10:59:55 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC95C10E1E8
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 10:59:48 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xhPV1-0007Tt-ST; Sat, 26 Dec 2026 05:59:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
 From; bh=1y0Ipdm0demNUkafoP+ox0/zmq4Lq5Zcm9hQMgqN9hA=; b=ld5QjEp4fVfDvaRPl1bF
 ocGDqaz3BJyYKOzaq5LqecdBviZNqbld3Zz6frbR7jq64ZUBkBVQhKdQ83Mk8ulVbPZsSaLCu44ri
 DVsgRtfdCVtc3Ki0b4B8by/90DtSD6R3/3gZSBhcMq7NPUWqJ0HSTUCPSTiV93c7DuGCDM9IZUZCG
 I5z4+3WvtxWGJjHjSPlfwNwVDsO/qiIJzH4JXxcALB/52wx968WJ6P3+9u2MPMHjjDxH4W4E/wqTH
 4SNH2qDB1qIrXqUW9gQmsKMWmO4Ix1idaU3DAWjEHI5cU6/41dJu61wc41NSkb+ykKvb4MtaO8GRl
 XMT9tSxu71JE+g==;
From: Anush V <j@gnu.org>
To: Craig Andrews <candrews@integralblue.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,  Maxime Ripard
 <mripard@kernel.org>,  Thomas Zimmermann <tzimmermann@suse.de>,  Helge
 Deller <deller@gmx.de>,  David Airlie <airlied@gmail.com>,  Simona Vetter
 <simona@ffwll.ch>,  Rob Clark <robin.clark@oss.qualcomm.com>,  Scott Wells
 <gscottwells@protonmail.com>,  John Mehawej <john.mehawej@gmail.com>,
 dri-devel@lists.freedesktop.org,  linux-fbdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/3] drm/fb-helper: Keep blanked outputs off across
 restores and pans
In-Reply-To: <20261225032003.117431-1-candrews@integralblue.com>
Date: Sat, 26 Dec 2026 16:21:57 +0530
Message-ID: <87sdzkz54i.fsf@gnu.org>
References: <cover.1798137943.git.j@gnu.org>
 <20261225032003.117431-1-candrews@integralblue.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Craig Andrews <candrews@integralblue.com>
> Date: Thu, 24 Dec 2026 22:20:03 -0500
>
> For the series, as backported to 7.4.0:

Thanks for testing all three patches on the RX 580 and checking both
monitors across the VT switch as well as the last close. I've added
your Tested-by to all three patches in the v7 draft and noted the
7.4.0 backport in the cover letter.

Anush Veeranala
