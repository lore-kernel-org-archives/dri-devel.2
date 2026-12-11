Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 433AB606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cW2NTuTF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F6A410E66D;
	Fri, 11 Dec 2026 03:24:57 +0000 (UTC)
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com
 [209.85.219.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61F7C10E66D
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 03:24:51 +0000 (UTC)
Received: by mail-qv1-f52.google.com with SMTP id
 6a1803df08f44-9213922de73so8659826d6.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:24:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796959490; cv=none;
 d=google.com; s=arc-20260327;
 b=lKgfW5B/qYIBVQh38/0R2vquYLVJvgFDhgAG/3m7/edilAfR1M5V2eYcUL5VZDOUJf
 zYad3pCOvypuIkGXOnDi4/m378eJs2o0do5p61SVeU49bL7cVR/G6T7GvExqLEwmvr9P
 Lh1QgPAeMA64RABNlbGPpY2A5DI2GmxhoNaCCs0YIvpf/gvhgViSdEIytz83KD5E3kav
 yqPf/MuyzPceZ1ZctEMhASEzh+48e7RB1BP7bmazLgn1LvfvpKTUzmnjyQ0j4miSqPt5
 jzzd9dNmZWwiz3JjbhpE6e1mWOuyyCxqesEa1kqZE3W7liUCkBwM7vZGNAAKQbKexYbf
 TcRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=RDGM7GFJVGl5cUMVfRL2evgwx1hR7HEl+rFd9/IMJ/U=;
 fh=Pw2G4vVFfi4/XsDHYKCD+ALW2/XDf3dA1tXba1UFb8A=;
 b=TpkOq6oM0+BKnS4Y2iNCoF8MvDyv83HvpS+UWbX6Fj9UoZdb0fTL1lDHkTYVcJsl5k
 jw59WIrkeUTGqTyKHaSkXR7prJLaeOKRSReOt8E32Q8dg8VchHVjSErdfU3PauqCnBWH
 gCxjoJDIrgXuXz3B05XH39gWvJGNgCFJzbyufJxSf0gciV8NmC6rp/EeCI2PwmMN4ccJ
 R9AFt+EuyqaRTeDdwM1lA2/M8G0OKczP7ym4j2R/mOKEsLZ9qRWvPHa0YML3waIL7WBR
 TFbSgj4ecTfooMFqcAIEJfH8juchgK5CCM+6Tf3+b21E3Vlpgf6Zbgwz2lUDYtW4Xs8L
 XI1Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796959490; x=1797564290; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=RDGM7GFJVGl5cUMVfRL2evgwx1hR7HEl+rFd9/IMJ/U=;
 b=cW2NTuTFAKnRF+UuTp27NYFOxi4rsOZj/VkWqZECzFPArjE9sBqlLmHJaPaZvDUPzp
 gComuBwFTz9D1Os26UF8y/mXZb6ivGH31iRz0RqZvIgP/FCClicSYFFBkTDp1tF6lane
 gBnSBOJJrvbBQ+77DLSf8weanJoSWAT2DlBDisGB7czoocz01kRqXFVxOzFjhevUPaJQ
 aZ72b4goFnidJmLw4jf5IdzrX+cXIRGDYF3nl7RQbEA9fPyhKYhB1vP1PtRtO1cmy0fQ
 IEk6GXpTl7Bo/sz1r1gBU8bIkJff3z3WmSgsoqX6hLtlBUts26bxVLX02yYpWVJrxwyg
 0EZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796959490; x=1797564290;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=RDGM7GFJVGl5cUMVfRL2evgwx1hR7HEl+rFd9/IMJ/U=;
 b=jkhhILefa7I6y10CLi+LXx0Z0NIvVRqJ1GWIx6vMFn5uCLzYf3yVvCx1Rgl0SJP7xg
 CUVWBCxyqCKrNPohngKgzBpbJ1nTDQx/Y7Bulr5pML2SusQRQqsPhK+HXNxHg7jMehv1
 Jie+RcKmeH8K0VXznLGJwYfAatqbfE/ZxixSIuSQXbq6lbQWhcRkfTZXIGubrsNyiioY
 R/jKObJmYW2Tx5kwtR4DC4CRlF50IuTsFBWgDbZsaqk5Xr/lXj3eLpQGPE8OHJhuJTDR
 iGn54Iz9RW6w0el/DkJhLM07MSfjzffagDenkjKGzBazlNmOs653JlWh0zGfeXJtkQCp
 Hywg==
X-Forwarded-Encrypted: i=1;
 AL+hErERg3SyjNv8TrnzolPo1z9QrLKJAX+SRAmWSgRsReQ7QeqQPrVclZn/qFiP4fkK8j+DpXSzFh/6Qk8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+iKQwJNubwmVUh/kOnUyjrbt2gBAvEFwQ0ErA5Iz1dwvki3M7Z
 4ADHRCJTvQwRJxMtJg8y7TlMd1GeG8stTu2NoJSYVVmKX8fu1jhPDf6R/BGb4olKcuXTuRSNFOE
 +DBI1dMrmrY8sPY6pE+vGZGe69uQlNFk=
X-Gm-Gg: AZFdTZf+tROrI3jDI8EvcIPp54LAyqWK8Dooj7L1Q+EVi/LpGuSUSSVNfT8F7t2It0k
 tIUBNA8dk3V947L/KE56v4tsiZeRwSpj6sVJx2RsncrdNyLVm2MqLMZNOjdCGr0ipbrk+kUI9Jt
 H0cCFruKsADjXSNsM70Sqnt3WekHmkLlpzqBpCxSvMw/3az3DuC7fXwEjrvFRiKX1GzDDy68+33
 4M24UjxrxLCASDFuzDY3WPOrowxs+a/cjGw88xFVGg1ViMdRDLIBvW7rqQGPzHXDFZjjyLAN1AL
 odc2wDq3W8lSG218FNSAzy4yijCKa6OAp6GuheWWX156rMtWJwTSEPkyqFIB7ZfqCs9R3slIDp3
 w6kLxmeRVkebE9iQrJyM/JUY9D+e42byOkdkbKUzTfLnqXbtoy9hxVRd0XMYvg2dOCKolT85iVt
 uqPY+tZ8BZGMCXSVLK/uAZvg==
X-Received: by 2002:a05:620a:4094:b0:949:57b4:387a with SMTP id
 af79cd13be357-94ae6d150d5mr186212085a.36.1796959490257; Thu, 10 Dec 2026
 19:24:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <axq3MliwtNjjHPNt@sirena.org.uk>
 <781e98e3-6e0f-4d2d-b454-cc8f30eb4095@foss.st.com>
 <b160bcb0-0e96-4143-aeb6-3819f9862558@sirena.org.uk>
 <DNH60F4TZ6TI.3OX2QI54XIKY1@kernel.org>
In-Reply-To: <DNH60F4TZ6TI.3OX2QI54XIKY1@kernel.org>
From: Dave Airlie <airlied@gmail.com>
Date: Fri, 11 Dec 2026 13:24:37 +1000
X-Gm-Features: Aa3M54r7kpPj4OQSJNIUhv6l9LWcB0KjmXACbp7sYDk9CsAEn-qTQe5vGeZrhec
Message-ID: <CAPM=9tykPADTCJCrEDgiSM7xU=4-yyk0TRhCuh6GMtvcyssM8Q@mail.gmail.com>
Subject: Re: linux-next: manual merge of the drm-tip tree with the drm tree
To: Danilo Krummrich <dakr@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Dave Airlie <airlied@redhat.com>, DRI <dri-devel@lists.freedesktop.org>, 
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Pengpeng Hou <hppiscas@163.com>, Alex Deucher <alexander.deucher@amd.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ack for dropping the drm tree in favour of the drm-tip one.

Dave.

On Fri, 11 Dec 2026 at 01:51, Danilo Krummrich <dakr@kernel.org> wrote:
>
> (Cc: Alex)
>
> On Thu Dec 10, 2026 at 3:56 PM CET, Mark Brown wrote:
> > On Thu, Dec 10, 2026 at 03:51:17PM +0100, Raphael Gallais-Pou wrote:
> >> On 12/10/26 15:29, Mark Brown wrote:
> >
> >> > from the drm-tip tree.  This went wose than I'd hoped, I think I might
> >> > merge drm-tip before drm tomorrow, that seems more likely to DTRT.
> >
> >> I'm truly sorry for this trouble.
> >> I don't recall having merge conflict when I push onto drm-misc-fixes earlier
> >> this week, which is odd considering your conflict.
> >
> >> If there anything that I can do to help ?
> >
> > This should all be sorted out by the transition to the drm-tip tree once
> > that's completed I think, it just looks like a typical noisy DRM conflict.
>
> Ok, so this is an interesting one. In your previous reply [1] in the other
> thread you mentioned:
>
>         drm-tip is actually just after drm currently but I expect it'll work out
>         until drm gets dropped.
>
> Considering this, I can reconstruct this conflict.  The actual conflict is
> between drm-fixes and drm.  drm-tip already has a resolution for this.
>
> Now, since you merge drm-tip *after* drm, you already have your own resolution
> of the conflict, and since your resolution and the resolution in drm-tip differ,
> you get this conflict.
>
> If you move drm-tip before drm (or just remove drm; Dave please ACK) you
> shouldn't see any conflict for this at all.
>
> That said, I'm not entirely sure the resolution in drm-tip is correct.
>
> @Alex: To me it looks like Mark's resolution is correct, can you please double
> check the resolution in drm-tip? If I got this right, it should be commit
> dab95b94f727 ("2026y-11m-25d-14h-36m-36s UTC: drm-tip rerere cache update") that
> carries your resolution.
>
> Thanks,
> Danilo
>
> [1] https://lore.kernel.org/dri-devel/2f2a886e-4d28-40ee-aa21-163425a73bb9@sirena.org.uk/
