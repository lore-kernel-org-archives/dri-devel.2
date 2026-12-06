Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF7C606A338
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 13:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7piLxaY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDB3E10E171;
	Sun,  6 Dec 2026 13:10:04 +0000 (UTC)
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com
 [209.85.128.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7EA410E171
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 13:09:57 +0000 (UTC)
Received: by mail-yw1-f172.google.com with SMTP id
 00721157ae682-8b51389f58cso23876307b3.3
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 05:09:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796562596; cv=none;
 d=google.com; s=arc-20260327;
 b=nFHqObt1sR2E0pXu7Q7iJhzPJtAm3JfWVqRAHj6RO7a3Br8lrlRI1CUj2SibFYv2Uq
 BJMG515xuU1oaiXaow6rWhf/Jr7ofPykBSOAVPUSUX9ENOprg8ZJTTckNmZDMXX0osk3
 GwGHcYoD+pYZ+mHF2hQXWeW2aVfGGyEPIxg6B/52Kyl5SO8sGccWEyelmMwpIqE063cI
 xxC8B0V6SUhP48flpRaFFWhdbghVqD/W/EC0ZI6d7BxA8QkrXOC/CPeccarjwsv/iW1f
 kqcPuQ18bkbAcE2lJilW5mmmB/ZMrBLa7F1kWmOTEdTDErLyTtrlt2zwF9V/8aGv6QWT
 WQWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=+qU13ceQxXSOEoZ01DXaDWNY5UgX1EZVnuToM4NRfeE=;
 fh=4aUnfxv1ga526GV6PEHTkAxvRxH7ZBMSVCi7zAlBthg=;
 b=aAue5wPYtXAURTyYuxKEif9xhLibWSW7K53v40MGh40EZ+lFjGsWp/ovToI2tUmwe8
 z1dGSjM0E526oFHXzNHQyKd/gGZsO4q+GuFvc+XgZiCUl+cR9rSxi52TBpJpY9LSt2qI
 oL2CL4FYXZfvhFDmKJdUlrFdUc7mDGcgjSFPyv8jIxmgV4Wfzl2sx6ntfcF4Z8XLilXF
 A1dvKVL6abTLaUkH5S82+kYMfQYI0GhWX7w9lQUxAevYuee+Y0EgzWqsWYNju9LREauQ
 yr3OgisWfxgWBswL/OglAZh9S0C6s5yR/0IcITEkUj6QV1dfjfJLlxTl3gT2BmKcckAO
 eSxg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796562596; x=1797167396; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+qU13ceQxXSOEoZ01DXaDWNY5UgX1EZVnuToM4NRfeE=;
 b=x7piLxaYvR/cJzSM3Xm7JNMsj/EhbRoNQBKF5L63Mgc3IC452QDrVkhHZMWz5PXSuY
 471qKBSmy/DWfoTln/L8AbLPvuugtKTg0Vokke/QzFM8qIcvY8KHVR0aGnBhLIPAEGbp
 qZiJga2VjabJ0JEFnTAZX8OAJrTnAEVHpLV6uRn1VrYi4GS6iL7OV+3+CvpXRerSGu5Z
 4IVKADh4Jcm66cBg8YuPFzV6lguLkRz/vX/9vTOrfpU2T4Cv0q8Pfj+wypxx1e82MNvz
 MvX2ZBH4ErrZAexG6QjuVD2QzPW8GHU8+XYTeQz4wjR1sGMaXhwjfoXJiyLuAqAJthtV
 YQrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796562596; x=1797167396;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+qU13ceQxXSOEoZ01DXaDWNY5UgX1EZVnuToM4NRfeE=;
 b=xBBCK0W09KufNpsvnB4R/184ytoFFYUEMt5ATR5GyenFUKFfukyOXKF2LOa6WuT4aC
 WzubYUnOytDKF7P+htNOM4QEtmAHD86xuqB8lNXU3cFT6S0wYDAVrAlXXP/VYJUJb4Ji
 gUqYUqN8yy8gJ7lPqX9JdA+vqX1sZUJQubHL5annyLocFMglruRmxK74kOc3sEPQuG9+
 Rp29BZBzxYO6VeeexhE/hUDT8q5mXnzNqxQGLLwWrhBPfUlOBGFZE0Duy9SdzZ118vuU
 50ZAGWEwczWhtCeWdfLT4GL+5cs8zwaNkWf1mRhEfLPcDo2No5pECanARneZ3TGOIBsH
 mXIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEeBT9MgtSnK6gkcMu4wjrIVMiWbN98uwBAQueOIC1fHVrBUFBvdG6gdb09r4MXhEq/p8NCP0NHSw0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHpIucC2hSWDZxHop4S2Kpkqk93mI+p7hwqscLEX6hANa8xDLSg
 myQEzCrlizvDWmOvxZq++uEMDrQpoGmLBJZDr9637SIXxeOvqkqQ0FeJ1gQKP/Akrnl+UM7lsHk
 sIA7vN1eKg/hrSk36IuViuzn+C/DUhdM=
X-Gm-Gg: AZFdTZd60FlMUhpbiwaw4OUHXB96Zj0P5aPSoqOtDzZU+lJ+dzn6sF5VmCpV5ni0TvQ
 k/NfhHX0Swkdq/vJpZL7lv63Z5KgZSj8/JWZrx96IrUL5WMMf8weGFQamicma5krRf4x46suke6
 UbYA28MKJMQ2eQlih7OuC40TBlStjZhtFgWr8KOUJugJiWs/+67sQwencS3r8ISZuyODdxvaW+5
 viqcDZZm5nQYOiwytUUSsn7lR9fxcIv6+CEH456AswcMlOvXmAfF4uQ+f3Pj4ViG0i5AnD9mkdC
 Z6DUqYaUGJXncF82CfAt5YxqvNPbL3vlx+WOzT45/uwJCeIeSiAjafEaZ4brSZH3GdHpkCITUci
 +ZGlnjepvoKzMzE77lqkXap3NbypgBpiugKYNphA=
X-Received: by 2002:a05:690c:6101:b0:8b4:cd96:e2dd with SMTP id
 00721157ae682-8b659da80c7mr27749247b3.14.1796562596308; Sun, 06 Dec 2026
 05:09:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206025407.560876-1-sidong.yang@furiosa.ai>
 <CAKbEznsZaFFvpy9sWg4X6a_GxDyc2w+Rh5XmVaksFeDcV4y-nA@mail.gmail.com>
In-Reply-To: <CAKbEznsZaFFvpy9sWg4X6a_GxDyc2w+Rh5XmVaksFeDcV4y-nA@mail.gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 6 Dec 2026 22:09:45 +0900
X-Gm-Features: Aa3M54qEIbYHxk7GrDWYgfzU9gGZ9qZo14kH9BMjen7W-O_4FCxfE5KShU7O6ac
Message-ID: <CAKbEznvL3igGQQrYLPrEKZaWOudy_mPzXNMt2R8-JtBZgo7UPw@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Count a core only after it is initialized
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026 at 9:26=E2=80=AFPM Gyeyoung Baek <gye976@gmail.com> wro=
te:
>
> Hi Sidong,
>
> On Sun, Dec 6, 2026 at 11:54=E2=80=AFAM Sidong Yang <sidong.yang@furiosa.=
ai> wrote:
> >
> > rocket_probe() increments rdev->num_cores before rocket_core_init() has
> > called drm_sched_init() for that core, and the DRM device is registered
> > when the first core probes. An open() during the probe of a later core
> > therefore passes an uninitialized scheduler to drm_sched_entity_init().
> > That is accepted today, but [1] is going to reject it with -EINVAL.
> >
> > rocket_job_open() also reads num_cores separately for allocating the
> > scheduler list, for filling it and for passing it on, while a probe can
> > change it in between.
> >
> > Count the core once rocket_core_init() has succeeded and read num_cores
> > once in rocket_job_open(). A file that is opened while cores are still
> > probing only gets the cores that are ready at that time.
>
> IIUC, the root cause is that the DRM device is registered when the
> first core probes,
> so it is already exposed to userspace while the remaining cores are
> still probing.
>
> Could we instead defer the registration until all cores are ready?
> That would remove the window for the race altogether,
> without needing release/acquire or extra conditions to manage it.
>
> The component framework can be used for this.
> Roughly:
>
> current:
>         probe(core0) -> drm_dev_register() -> probe(core1) -> probe(core2=
)
>
> new:
>         probe(core0) -> probe(core1) -> probe(core2)
>             -> aggregate bind -> drm_dev_register()

I've sent an RFC patch along these lines:
https://lore.kernel.org/all/20261206-rocket-component-v1-1-57d3585c69fd@gma=
il.com/

Any feedback would be appreciated.

--=20
Thanks,
Gyeyoung
