Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05479606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 12:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=O/U0/Tmj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B6C610FA28;
	Tue,  8 Dec 2026 12:20:07 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3AAE10FA28
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 12:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:Message-ID:Subject:Cc:To
 :From:Date:MIME-Version:From:Reply-To;
 bh=4OMfsZRpgwZR3tZr/8jkViF8UFZyIFLDTyEGcrBpp0I=; t=1796732401; x=2112092401; 
 b=O/U0/TmjTLisRNqYO+lELdpyU9Kbiuo4hWqY3JWXXPoP+JpD6i1xm2P4wdP4O0tGchYZY1IlUWq
 56/xQqcr34g1tdfIrdm2hOq15Pn4uCEiG2NG4CVqnPzVgh9wEvsfTQYk2Oe8Quh+K5cQEvYrBn0G8
 thz1icqAZX8ckNp1aVTEaSZ55X0j2GYnoFwM/oHv3Pf+eVHU+OsDbAFsIyarfiNsYKXDa015qg73z
 94b6O/xUa6qOJbCFM4eGFLfrd56QBJ9UvA8CNNjEx2AWd81JGOBc0khqZpWDdyQEF+XJm6a4bsSJx
 68sURc6UkdOGo3UC/t8FWPCEPXXkdoeRkX8w==;
Received: from maestria.local.igalia.com ([192.168.10.14] helo=mail.igalia.com)
 by fanzine2.igalia.com with esmtps 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <mwen@igalia.com>) id 1xauAd-00000003TOs-0dC0;
 Tue, 08 Dec 2026 13:19:47 +0100
Received: from webmail.service.igalia.com ([192.168.21.45])
 by mail.igalia.com with esmtp (Exim) id 1xauAb-0000000ELAX-3r2T;
 Tue, 08 Dec 2026 13:19:47 +0100
Received: from [127.0.0.1] (helo=webmail.igalia.com)
 by webmail.service.igalia.com with esmtp (Exim 4.98.2)
 (envelope-from <mwen@igalia.com>) id 1xauAb-000000024J7-3ExA;
 Tue, 08 Dec 2026 13:19:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:19:45 -0100
From: Melissa Wen <mwen@igalia.com>
To: Xaver Hugl <xaver.hugl@kde.org>
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 contact@emersion.fr, daniels@collabora.com, harry.wentland@amd.com,
 alex.hung@amd.com, Robert Mader <robert.mader@collabora.com>, Pekka Paalanen
 <pekka.paalanen@collabora.com>, kernel-dev@igalia.com,
 dri-devel@lists.freedesktop.org, sebastian.wick@redhat.com
Subject: Re: [PATCH] drm/atomic: reject colorop property changes in async flips
In-Reply-To: <CAFZQkGwgHrTKC6R5q0L2n6QYosRfbT9M2_QxkQ+ZvY2DGrCQig@mail.gmail.com>
References: <20261124183532.1335786-1-mwen@igalia.com>
 <CAFZQkGwgHrTKC6R5q0L2n6QYosRfbT9M2_QxkQ+ZvY2DGrCQig@mail.gmail.com>
Message-ID: <65c2a0f0c2f135ef35d7b4fcd446b1af@igalia.com>
X-Sender: mwen@igalia.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Score: -48
X-Spam-Bar: ----
X-Rspamd-Score: -2.8
X-Rspamd-Action: no action
X-Rspamd-Bar: --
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04-12-2026 16:36, Xaver Hugl wrote:
> Hi,
> 
> The change lgtm. Consider it Reviewed-by: Xaver Hugl <xaver.hugl@kde.org>
> 
> - Xaver

Thanks!

Applied to drm-misc-fixes: f07e7628efe815fb7e4b17eeb3f0f00b7abeafd4

Melissa
