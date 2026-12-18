Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C1A606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=CdmapsKM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8764F10F23C;
	Fri, 18 Dec 2026 18:02:42 +0000 (UTC)
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com
 [165.173.182.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DDD7410F23C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:02:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797616942; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=SMR4XSVVDNr9rnTkGopX+xD2gQ9/s/EQi4pkylEbt90jWiCd3cOrxWcCOOgAUzm7+HZO1hWTyf9je9wDVcdCRWxSnK4UT8cQKB/e547pX64XPYrHyjqKEtf4rXyEZWidX5YdrOPjslO2ofQNnMtKyiw52vM4aWju4+AgGhkFdnU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797616942;
 h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=auxvQzkwYksXNnUprdlufs3Wxh8uNRJf3kHR/kXKQOc=; 
 b=V4hQlJS5R3tetyZ0CalMgLo2oWfOdahTKqXdafp0IbpBh0l0BZm5Qaqk4FCCTuni7sfn+Fj08FT6ewC4r32gay6sLELgxy/tGvh+ChxElUvg0pcRjc6kqIR87Py2jsi+Sew4b9jN3JB6/LXbHvDHcdMndQOcdSOixq7lmIXfHRE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=adrian.larumbe@collabora.com;
 dmarc=pass header.from=<adrian.larumbe@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=CdmapsKMaWnyOUuob9YlbA2au9RbZ1rBmU593MQ7fjSQ0Oj0GaeFODDEUj0RphU3muhajMiqDcFMVX3/9ZZ9CU5roOSvhvF4jealum1iURI3sHH8nHREeFNdJjNJJtJ8et7jjszEvPzEMP0uNGFjsnRLN9TGXbvj2e3C0ySDy7M=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=auxvQzkwYksXNnUprdlufs3Wxh8uNRJf3kHR/kXKQOc=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179761694115913.771230141583032; 
 Fri, 18 Dec 2026 10:02:21 -0800 (PST)
Date: Fri, 18 Dec 2026 18:02:17 +0000
From: =?utf-8?Q?Adri=C3=A1n?= Larumbe <adrian.larumbe@collabora.com>
To: Yash <_@y4sh.dev>
Cc: Boris Brezillon <boris.brezillon@collabora.com>, 
 Rob Herring <robh@kernel.org>, Steven Price <steven.price@arm.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 bobmcd@tuta.io
Subject: Re: [PATCH] drm/panfrost: fix kernel-doc of the shrinker init/fini
 functions
Message-ID: <ayV038DHew-cphT5@sobremesa>
References: <20261203-fix-h2-panfrost-shrinker-doc-v1-1-7a54a0986f4b@tuta.io>
 <XQhJxjSD2DkaGEYWRKn6mt3vfwgDG8sPIcHy@y4sh.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <XQhJxjSD2DkaGEYWRKn6mt3vfwgDG8sPIcHy@y4sh.dev>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.605.65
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yash,

I already reviewed the patch, but just realised I had forgotten to answer you here.

I think you have push permissions for drm-misc-next, then it's fine for you to do it.

Cheers,
Adrian

On 15.12.2026 17:41, Yash wrote:
> Hi,
> 
> Gentle ping on this kernel-doc fix. Is it OK to go through
> drm-misc-next, or should I rebase/resend?
> 
> (Writing from my other address; the patch was sent from bobmcd@tuta.io.)
> 
> Thanks,
> Yashvardhan
