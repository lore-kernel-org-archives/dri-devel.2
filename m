Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4204E606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=LnUgO+eD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7F8710F0E1;
	Thu, 17 Dec 2026 22:04:39 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6811E10F0E3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 22:04:33 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xeJaP-0000EM-11; Thu, 17 Dec 2026 17:04:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
 From; bh=IVqR1TuESoxu0LwPur30/Z6qmdcR/Hl5MvgizrVKuZM=; b=LnUgO+eDqsB0lDhIhRKU
 z769cpCiTSvldcD5wufq5iTD4k8lQlYZC/aSs7uDDEE+e0oDKlphRi56cy9t604Ne6E92VKfbBYdo
 jYQoxB/uW0I1cmKcuqYFFK6HerEsQJy/QvkrauY9nP3hD5SYQXe1b+ZVsvHw8Dagz2sblYGmp4sDb
 7+DApfVEzSy1/w/QYd8+ljXtJL+zSupFECf/1VVOW8pPWRL0spAvq1M/hMThrzmT/aGHemZBqAMkI
 CuUqv5mDrROhJTCVxbErRfC29Y6uyDS41nTi7VST9/gBZOY+PA7tM2zXf9HyYMSK/E5I9xbXj4fKT
 7yjUyVoaXAvyiQ==;
From: Anush V <j@gnu.org>
To: Scott Wells <gscottwells@protonmail.com>
Cc: "tzimmermann@suse.de" <tzimmermann@suse.de>,
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
 "mripard@kernel.org" <mripard@kernel.org>,  "airlied@gmail.com"
 <airlied@gmail.com>,  "simona@ffwll.ch" <simona@ffwll.ch>,
 "robin.clark@oss.qualcomm.com" <robin.clark@oss.qualcomm.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v4] drm/fb-helper: Keep blanked outputs off across
 restore, hotplug and pan
In-Reply-To: <jxSZB-mm5RDRBSJ5T_QZQ8fpytL0-9CGfU5YvGulxWrGAzaMem1KF_NacZXs49bsxONzoAZYNecuH4CEno9hFmQ3iqXnT1CCN4gs0vVUv_Q=@protonmail.com>
Date: Fri, 18 Dec 2026 03:33:44 +0530
Message-ID: <87v74r5zun.fsf@gnu.org>
References: <CV2Njm3wqTLeAsIZWEetxayGjYbUTDFRF7lE3IvQHY03GT9XP763niFFa6-N-3YbDrH-Z5i3Vb_eQ-eg4UKhwwWArayW_cenGEs_e_grLQU=@protonmail.com>
 <yKgOejz9xMMf4TSFg4JImQjsWZbEaXTD2H6DhBrxN0reUgwPgdG7c5FTt6kfmxbFhK7uNmRKsl7Kc7OavS-LQAxkqv7c6wEpXXpOQ5sb2mM=@protonmail.com>
 <jxSZB-mm5RDRBSJ5T_QZQ8fpytL0-9CGfU5YvGulxWrGAzaMem1KF_NacZXs49bsxONzoAZYNecuH4CEno9hFmQ3iqXnT1CCN4gs0vVUv_Q=@protonmail.com>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Scott Wells <gscottwells@protonmail.com>
> Date: Fri, 11 Dec 2026 18:14:13 +0000

Hi Scott,

> I remain available to test a revised or backported correction and
> provide additional diagnostics if useful.

Thank you. No more measurements on an unpatched kernel are needed:
your close after the sysfs blank is the restore at last close, which
the patch keeps dark, since it records a blank through sysfs as it
does fbcon's.

I'll Cc you on v5. Your open and close test on it, with the CRTC
states before and after, would be the test on real hardware the patch
still lacks, and a Tested-by from it would be welcome.

Anush
