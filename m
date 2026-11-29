Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B435606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 12:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mwVuI/9/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D75410E84A;
	Sun, 29 Nov 2026 12:30:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36BAA10E84A
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 12:30:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4B11C60D86;
 Sun, 29 Nov 2026 12:30:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D50A91F000C1;
 Sun, 29 Nov 2026 12:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
 s=korg; t=1795955431;
 bh=w8+gKnt+CT2m4/Jba636KiYI/Ptd0Tx1iKM8h/7bogU=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=mwVuI/9/UfuyJx5CfpeOuaBC8cgGEQfHJFHs4cfox/yNsAOdKa2zMP+MrNUAjvLmb
 LbjbMnF1ojN1oBr/m5vJ1ahC/vUqvmXaDNGgwO47DTNiHnne+Em1BfpA4WigtXmGz2
 iAQXy7YdXNCalSzL2y8NWI8f3afrOH+8yffZM+nE=
Date: Sun, 29 Nov 2026 13:30:28 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Cc: andy@kernel.org, error27@gmail.com, cenzhang@linux.microsoft.com,
 dennylin0707@gmail.com, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev,
 linux-kernel@vger.kernel.org, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v4] staging: fbtft: remove unused fbtft_init_dbg()
Message-ID: <2026112955-revivable-unwelcome-6b95@gregkh>
References: <20261111163819.143147-1-himanshu.bakshi478@gmail.com>
 <CAGLmz9+PdyZbZ4u5UJ+n19nwoYKR4gOgVYMoogZ7CdmNG-=M2Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGLmz9+PdyZbZ4u5UJ+n19nwoYKR4gOgVYMoogZ7CdmNG-=M2Q@mail.gmail.com>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 12:09:38PM +0530, Himanshu Bakshi wrote:
> On Wed, Nov 11, 2026 at 10:09 PM himanshu bakshi
> <himanshu.bakshi478@gmail.com> wrote:
> > Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> > Reviewed-by: Dan Carpenter <error27@gmail.com>
> > Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> 
> Hi Andy and Greg,
> 
> Just a gentle ping on this patch, It received Reviewed-by tags from
> Andy Shevchenko, Dan Carpenter and Hungyu Lin about 18 days ago, and I
> wanted to check if anything else is needed from my side before it can
> applied.

Odd, for some reason this isn't in my queue anymore, thanks for
checking.  Can you rebase it and resend based on the staging-next
branch?

thanks,

greg k-h
