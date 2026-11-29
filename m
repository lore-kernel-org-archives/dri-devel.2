Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9071B606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYxa35vL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83C2E10F1B6;
	Mon, 30 Nov 2026 15:17:22 +0000 (UTC)
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com
 [209.85.210.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79A5910E87C
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 13:14:24 +0000 (UTC)
Received: by mail-ot1-f48.google.com with SMTP id
 46e09a7af769-86210f31496so5160511a34.2
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 05:14:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795958063; cv=none;
 d=google.com; s=arc-20260327;
 b=E2OqufjkbHJv3VKjxqUQJpp+s2OU3JA9038Hu9HIgn7H+cw3vy8UI1XLinm/9IKaOo
 gj6qWHdrjnyeHEaZZZnkEMCSjDl3pxG1XR2/Csk4ztxOcC22UVsBIA6cIe5ipj5wqafZ
 xK+Of74j/2MSl4agmS/6G0J6UASSa2N2uQA6lsOST9r9SmkKauXioVaV+r/et6Dgnhkp
 1BlKE4JLzioTm6i3riDGBVsRVVoJDYdcZy20Jz9JfMEBAeisensG1JbzQi2eVsltJDj1
 reeN+LokcZAaMLuUp48hJj+8OmkLTP/0xKw4ypOrFM444r82MPlgWEbjqFAHti8Qr10q
 Dj6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=CdiQnlyqAma/phJCfJ9em09nT3rBueoV5mCizmYUSnA=;
 fh=DzScZw+SW3vi9ZgAHXVoqwV6LUkBlAJKWmjnqtILNEM=;
 b=KpTTtNIXnkulXBVhtASaAwiumnLA2ofa5UoZ6+a9/YWXxJHEp7UA4Y7gEMdA5BYjpo
 Zi8t1oqh/EOtIy6s08Zbh7wDGi/p0C4Qz7Pqtpz8fDayUsr7TsdLldTROK83GEVRvy5A
 xuzc4yL+/fVL8K4stZByI6rlBJLpYZ4TgrqR0dqBdW0IbJC+KrCvM52htjCb1WkG7QnE
 IfyXTP6mB7Ktav0JH6PXs0BzoiO307/a4atBSI8mJ6CcWhXIQCpsP/LoBwC4jn42a2Gt
 48X/+7v0qN6YvXGcAHFP8dGtQush8dCW/lncmF6+CaMpyulmGF3JIYKlTvR+RH43P7av
 sYnQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795958063; x=1796562863; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CdiQnlyqAma/phJCfJ9em09nT3rBueoV5mCizmYUSnA=;
 b=EYxa35vLLqKWrzI6ZuIh59aMcrI27z6ngLInmYnxduYlIRwHN1Y3LhVvPChmOrVPx8
 laMJC2YyCvwwv8uItNF3/gllINPjSaxiXFcwR9ufGoobVPNdfVJPupmr2qsp6GnoQjfb
 gBfa1/TnETyQ8vddyQIFJ+2tFoZ8l94pyV7NxkVs0aDvTrswF4CGIA4Hrsa9qBfjQkcz
 u6PwDX8iSlSjLcwiHglpCf0YtEnQSH6SB4xeExOUTsyTuN3MMNi7pjU8aCBheOeRbB6w
 aw6jPbV8uit8zvfyFIuUyJ6YWeb8gBzrPvnkSW9VKXl41K8xrE0o/ZGenmclabxlV/fR
 r19g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795958063; x=1796562863;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CdiQnlyqAma/phJCfJ9em09nT3rBueoV5mCizmYUSnA=;
 b=LgKxCVZU7nzGg7onpC8RrztfIHO9HK8Vh2k+oAVhYRv98vJRgq17U5ppq2ymGJ7bea
 MzZne5s1DAVcazGzxU6Y8Ch7WNGG/gUB4M9tpjJMunWBk98YlPkZVbff4huLEEoA2dnV
 sr1LOBTS8QfeYbrRpthmu3+UJKNdWLIU/5ckrnKRkDgvyAvxzv/FlOcT5Njh6TEPgotj
 p4csMREFVtnHYVNXomX63W4kdRhpq5y/ZYhSNJhWiObgfFLB11WoU+3SPUuI9WlUjoeT
 3qAPAZXzW3FT+7PwcutceCn00ouWynBsfvtG6/1XMYkwwCVJPi3+DK2ptcqjFUZURje3
 YA9A==
X-Forwarded-Encrypted: i=1;
 AL+hErFQcbiSru9zvKRixjBCAxBq2zvUl/ZytBQDh721T05jzxcf/54kRjjkuVpSOwx7r1m7EpOQwXOsUhE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/hFvQO+fAXwfneAXhRu9QS7svhszehdybUmJ1oTe0JQHw9mMbe
 6VV9Y1GuR7RmQELLhFtVrEs3SSHKcCHK2UVkHWZsmk0UePB3PWm4Y5/cGoqc5Ha6buG2yte5RKp
 E1wPwWnZmwMARUeirh1S5uUpLFu+60ew=
X-Gm-Gg: AZFdTZeH6nEMvxizV3KVLH9BzuKXD3ejToratEWUnzwbxn3/fR3Z6bkNp7iqmx84Xv1
 QLOIiGyH1MZ7RUanA182IzE2Xqj+PzbdRf+ZRP0IwF6WuDaVek7d49p7Hlq4RgKSnmdRIDN4HZ2
 5Oa1DRnrQjL8Bme/8Zsyd5Qf9+5Y9bn2vKMTyW727fa3WYRH37q1RsuxlMjI5/nc35ZBIA5zrXm
 2oG6F+HCGZhbrxfsPCjRPLNicyJVkXkT2uOBkrB09OZjv32ELqdWInklVBo3LPrBumICrPrJJLn
 iO4z6Xpe3oHQi07rnBGp3pL6fuK2YFG0hkcHPhIyeEegU/WKtGn+mP5bcBdK0iJq1HDaBU8RaIl
 w5ziLERq70Q1cwhNNKrsoDs92bZoA0X0RjeJxLn3Z61tT02AaCPjIwmSNQcg=
X-Received: by 2002:a05:6830:25d0:b0:862:c685:84b9 with SMTP id
 46e09a7af769-863157cd1a0mr29652154a34.10.1795958063661; Sun, 29 Nov 2026
 05:14:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261111163819.143147-1-himanshu.bakshi478@gmail.com>
 <CAGLmz9+PdyZbZ4u5UJ+n19nwoYKR4gOgVYMoogZ7CdmNG-=M2Q@mail.gmail.com>
 <2026112955-revivable-unwelcome-6b95@gregkh>
In-Reply-To: <2026112955-revivable-unwelcome-6b95@gregkh>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Sun, 29 Nov 2026 18:44:10 +0530
X-Gm-Features: Aa3M54plQ3jr7uWCsKmgn0xy3gvCX0kTUILeCOMrRdqDd1RUXKMM4fm7rNuPYcg
Message-ID: <CAGLmz9Lq2xY1vgSN4=-pOC98j-1aDCj3PrKB8c27k3ZBrc259A@mail.gmail.com>
Subject: Re: [PATCH v4] staging: fbtft: remove unused fbtft_init_dbg()
To: Greg KH <gregkh@linuxfoundation.org>
Cc: andy@kernel.org, error27@gmail.com, cenzhang@linux.microsoft.com, 
 dennylin0707@gmail.com, dri-devel@lists.freedesktop.org, 
 linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Andy Shevchenko <andriy.shevchenko@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Greg,

I've rebased the patch on staging-next and resent it as v5 in a
separate discussion.

Thanks and Regards,
Himanshu

On Sun, Nov 29, 2026 at 6:00=E2=80=AFPM Greg KH <gregkh@linuxfoundation.org=
> wrote:
>
> On Sun, Nov 29, 2026 at 12:09:38PM +0530, Himanshu Bakshi wrote:
> > On Wed, Nov 11, 2026 at 10:09=E2=80=AFPM himanshu bakshi
> > <himanshu.bakshi478@gmail.com> wrote:
> > > Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> > > Reviewed-by: Dan Carpenter <error27@gmail.com>
> > > Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> >
> > Hi Andy and Greg,
> >
> > Just a gentle ping on this patch, It received Reviewed-by tags from
> > Andy Shevchenko, Dan Carpenter and Hungyu Lin about 18 days ago, and I
> > wanted to check if anything else is needed from my side before it can
> > applied.
>
> Odd, for some reason this isn't in my queue anymore, thanks for
> checking.  Can you rebase it and resend based on the staging-next
> branch?
>
> thanks,
>
> greg k-h
