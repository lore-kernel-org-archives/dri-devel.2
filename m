Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8B5606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqC7aKfG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0E0210ED4C;
	Thu, 10 Dec 2026 15:41:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46DDF10ED4C
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:41:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3AC6B62F0D;
 Thu, 10 Dec 2026 15:41:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EA1A1F0092B;
 Thu, 10 Dec 2026 15:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796917275;
 bh=ILLg45h9kB41LrJNaGePKH+TZmWYcsdlXNDAHhT35Gs=;
 h=Date:To:From:Subject:Cc:References:In-Reply-To;
 b=jqC7aKfGtkCnom/5serZLh3OWaGgBMw7NkfnZy2LTtlcbgH0CLoofh//2bNpfs/Un
 4+S83WeYLrSAHFE+yo5fl3jZbXHJ1nSj3FVbX+J0PFS6edQhzzyN7TRHDgl0B8Yy1n
 MHBJmGiE0ZPGFTRH24tJ82MIo4cgdHd+mq0sqEIKAdk3+jLgldAaIDRjrl7PLtFcRE
 LD9so91yPHxI53IOW1sEqKtHy+WA5FJR8Z6DL3eDOE775ktXhk5a96T9E2RF0GaPIz
 zUwiuP/GPPTyucN4L6bQHC1LskX8SQCtPvMg8NvYqXZ6yVIPDFJCMFoFA5iMw8RgWL
 v62+uM+pftmFA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 16:41:12 +0100
Message-Id: <DNH60F4TZ6TI.3OX2QI54XIKY1@kernel.org>
To: "Mark Brown" <broonie@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: linux-next: manual merge of the drm-tip tree with the drm tree
Cc: "Raphael Gallais-Pou" <raphael.gallais-pou@foss.st.com>, "Dave Airlie"
 <airlied@redhat.com>, "DRI" <dri-devel@lists.freedesktop.org>, "Linux
 Kernel Mailing List" <linux-kernel@vger.kernel.org>, "Linux Next Mailing
 List" <linux-next@vger.kernel.org>, "Pengpeng Hou" <hppiscas@163.com>,
 "Alex Deucher" <alexander.deucher@amd.com>
References: <axq3MliwtNjjHPNt@sirena.org.uk>
 <781e98e3-6e0f-4d2d-b454-cc8f30eb4095@foss.st.com>
 <b160bcb0-0e96-4143-aeb6-3819f9862558@sirena.org.uk>
In-Reply-To: <b160bcb0-0e96-4143-aeb6-3819f9862558@sirena.org.uk>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Cc: Alex)

On Thu Dec 10, 2026 at 3:56 PM CET, Mark Brown wrote:
> On Thu, Dec 10, 2026 at 03:51:17PM +0100, Raphael Gallais-Pou wrote:
>> On 12/10/26 15:29, Mark Brown wrote:
>
>> > from the drm-tip tree.  This went wose than I'd hoped, I think I might
>> > merge drm-tip before drm tomorrow, that seems more likely to DTRT.
>
>> I'm truly sorry for this trouble.
>> I don't recall having merge conflict when I push onto drm-misc-fixes ear=
lier
>> this week, which is odd considering your conflict.
>
>> If there anything that I can do to help ?
>
> This should all be sorted out by the transition to the drm-tip tree once
> that's completed I think, it just looks like a typical noisy DRM conflict=
.

Ok, so this is an interesting one. In your previous reply [1] in the other
thread you mentioned:

	drm-tip is actually just after drm currently but I expect it'll work out
	until drm gets dropped.

Considering this, I can reconstruct this conflict.  The actual conflict is
between drm-fixes and drm.  drm-tip already has a resolution for this.

Now, since you merge drm-tip *after* drm, you already have your own resolut=
ion
of the conflict, and since your resolution and the resolution in drm-tip di=
ffer,
you get this conflict.

If you move drm-tip before drm (or just remove drm; Dave please ACK) you
shouldn't see any conflict for this at all.

That said, I'm not entirely sure the resolution in drm-tip is correct.

@Alex: To me it looks like Mark's resolution is correct, can you please dou=
ble
check the resolution in drm-tip? If I got this right, it should be commit
dab95b94f727 ("2026y-11m-25d-14h-36m-36s UTC: drm-tip rerere cache update")=
 that
carries your resolution.

Thanks,
Danilo

[1] https://lore.kernel.org/dri-devel/2f2a886e-4d28-40ee-aa21-163425a73bb9@=
sirena.org.uk/
