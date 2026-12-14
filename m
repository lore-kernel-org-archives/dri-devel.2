Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C0A606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=boy8s28D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE0F410E0AB;
	Mon, 14 Dec 2026 07:44:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2CB6910E0AB
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:44:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BBA1243E18;
 Mon, 14 Dec 2026 07:44:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2041C1F00936;
 Mon, 14 Dec 2026 07:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
 s=korg; t=1797234242;
 bh=LklynFNosQsXSOAC/WHT/tc4MPtkh/CxAopKwt2I4p8=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=boy8s28Dv8zb7p5x8y6Sz/TNw2Trjp1gqmrGYjC95EmbW+gy8D5lNboXy6bf7mG+i
 4leBWz/yFlOnvmTpHjMjpAcTT0crEfCfIqOEOYVclE1ui2PKmnxeWD5UTO7sjB2uV/
 V9y2MWPkUbk05pOEn8cJEWZKG3bnF/6id88TZrrM=
Date: Mon, 14 Dec 2026 08:40:54 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Cc: andy@kernel.org, dennylin0707@gmail.com, cenzhang@linux.microsoft.com,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: remove macro trailing semicolon
Message-ID: <2026121428-decimeter-buddhist-8efb@gregkh>
References: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
 <CAGLmz9J5c+w4mmTmvrQUTT7hT+oX+w2wuTfLYkUHBnR5pVjjSg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAGLmz9J5c+w4mmTmvrQUTT7hT+oX+w2wuTfLYkUHBnR5pVjjSg@mail.gmail.com>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 01:16:21AM +0530, Himanshu Bakshi wrote:
> Hi Andy and Greg,
> 
> Just a gentle follow-up on this patch.

There is no context here at all.  What did you use to send this email?

Remember, some of us get 2000+ emails a day.

thanks,

greg k-h
