Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3267606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UD09ITDd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33FCC112797;
	Thu,  3 Dec 2026 10:41:30 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B9641127BB
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:41:23 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so116969795e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:41:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796294482; cv=none;
 d=google.com; s=arc-20260327;
 b=YhkGVGhbnL7XDtHMuVJt3vay2S8LWkxXTfdCjMEHrO7B5p+jl79ABntrFHZbLZOVuK
 Y0gZk75O4xYZlNoanczbfnBrN+DFnpcFHjpnDyqY2phm23o+/Wd4fmEQlNFWCSq+PLho
 DLh10UK4kmBKyA8jWRM0BMJBo2lmD1264f+k8r3JMZBflo8iu3Vm7qVOL716yegVz+CA
 AHQ/Gj/2MLg+MRDoGwwga4z/k6D6RInGmURT1j+iawXojXeVVsztKwseUtBB3gl/n6Fo
 WxWkWc2YtYVYYuG5hbehdoSPq0SJ6ypDmcXZAsMc3c4+wfgc0rPgHovtLEb3oqWFBXmi
 zwQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=IsHc2HG9+ow9MHD0ZqzIMkTs2dhvfegWbdoErc/xVpc=;
 fh=FRat0R2s7SNNmL6BY7iQtq07LHOC5XYsNtmIMuXrcRk=;
 b=g55BbStqxno/Jn4+lrFnfa1e3DArbBEeG3Vb0phfUM8eWUhmi93LOdc9cz0DfPjqAX
 FzwpzZObcKU5jrt6BgFpNVRaxycDbT6IM2/H5c5McROz9Yt5y6eDcyPkxMOSmZ4scTfO
 wsCpBWsflMF5uuEgehMsvvlCn2YHxssypNjzMgu/X2LD98jTlPv325UG1LPdZcoSaqQl
 QpextH7Z3JJ2AwCsaw6xRWMTXxxBdTf864BGLxfaGd+2blX7i3AyItTFz3rcCbIWXsFv
 lm4630Ler0M/8qSnuWXD1OWZzFXTPTxIPf/3gbxXWteKA6T1nzEP9WJKPFORibftFp/u
 UDRA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796294482; x=1796899282;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IsHc2HG9+ow9MHD0ZqzIMkTs2dhvfegWbdoErc/xVpc=;
 b=UD09ITDdLrPNe9gYYOWiebx6wkolnFTeyoQCijChSb9YrtiegsxmfeG71w8ZSBgeRD
 yRCsrkdkwc066ux6gnFyhoRPzM9BEy8ot0L4XCGv09m9NLRqipFCqwKg1+arOUjKJfx1
 qmpYIZKt+yxm/gJ33+nbkpiNGKTODJtvsBICD6z5JovBYOfCmu2kAVB2aD9qjZzcGC59
 KKVMxI4KEtYzmBE0JJe9bbKcrgIL0wj6jtHSuNnvdkoPgvp4oZP0K0CbU+JIsKG+KWnr
 A/t4LO6d40sD2f6G+83+yfX+P8X2RuVi1Kahwo+PQAVgtpQYe8A+SN8/Tvaa8Nz99cVF
 0ROg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294482; x=1796899282;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IsHc2HG9+ow9MHD0ZqzIMkTs2dhvfegWbdoErc/xVpc=;
 b=IhniZFki9Qaoy41fQN08HI4X7a7d36l6elLyWri4KzarvvVzg/GxzvPG8ur9YnX7xE
 djzsZ9R/DeH7uNo28YWc4hdW9xqtIKcvJCYTH4WcCVCaFal4nT1l7vb8WgKp6o320hfB
 SIycwNkWW6qGulxo1axdN3vK6v0Fin5vbwmXUODTPX7oaB88867nHgaQi0iKaQm2B3HY
 QlYHwJTPd+ncjWzaXHMHW4dWcFVAYgxJUP4T7JnPi7jJP3GzWvNuXmbdoRqBbWKQRB6Y
 yPMk06A0tbLST5YPTw1+GFtfclVe3902ReQdzDsaO7GkKdaaKSG7fhmKEA8MrC+Q0AVV
 2I8w==
X-Forwarded-Encrypted: i=1;
 AL+hErEFpvnqTnUMJkb80Q3b/NislhRK/lGZ82Hos7BG4ctfoBPslAtu6GXbSHO4ExUYy13ViJj+C2ozftI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z97ibQ3BEbJESWdfZGDROjPWkv+MG7TVOgkitTisy2XJIXb8w/l
 Oi08VdwzJpFENk51D3sRdjpOrI0oYg09mPjtgWC6QtPANoB9UdbADiWWzpomZCwZgOiQhvrs9K/
 nv9Udl0cZKRvLz0/Q7b3Ka6Lls76oXz3S30k35b17
X-Gm-Gg: AZFdTZdmA1OHS5e2npK6w/NMB1MQp69cBj/ruLYIA1YkGL3svAxrJJo4aIe02jxY/I2
 XChETkP6zeZgjwoCETGxCsPKQ+CssfP/qFwbkhSk54wcaJu0zgbaiIw8d6Vuqi+SZiobkUynZHU
 j5G0rvJcXhHuK8ZKrBHsTI0FKg+m0DuLz9LO3k70ezdy/+BotQWiDsxlRzVSwsYh07nspnAgL33
 5d2wzKW3bBg4B5rG5+MIcxfjGKaSUr62ELYB8laCJhH3EIdOxOl6Y5kJQpU1uQRiA/wLIWn1s7I
 XgH350ffsbJdOzOEuig+wdxDvakq78VL5yrExGm5Nzz7WAE+JrYxj7o0Rs0DwYMyDMu0fVzli23
 GtMOK8Fs9qQXS9zOZIMEeluZ2i0UEc5CpIIDfUxjOvel4wCQNB4I96wz2uZlesuMAzLE0ZzNR/3
 V0W0cOwRM6xAu8
X-Received: by 2002:a05:600c:1546:b0:4a1:fc98:1cb1 with SMTP id
 5b1f17b1804b1-4bb887c2cb0mr926554915e9.2.1796294481033; Thu, 03 Dec 2026
 02:41:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202113914.1660411-2-phasta@kernel.org>
 <20261202113914.1660411-3-phasta@kernel.org>
 <DNAETMXKVD6W.235BUDGLHC8QH@garyguo.net>
 <0475e49c9ef2c122f784f2fd449eb48e731ba1ee.camel@mailbox.org>
In-Reply-To: <0475e49c9ef2c122f784f2fd449eb48e731ba1ee.camel@mailbox.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 3 Dec 2026 11:41:06 +0100
X-Gm-Features: Aa3M54pj3syk9rt4KVw4urPlL9sVDLovY2QfvTpLAqc_dAhfiJKYwI68X9JjUZ8
Message-ID: <CAH5fLggdaY3dYi3z4N6Woc3sY8f7AuL-BDVag-UqB4d2=OOgfA@mail.gmail.com>
Subject: Re: [PATCH v3 1/9] rust: rcu: Add RcuState
To: phasta@kernel.org
Cc: Gary Guo <gary@garyguo.net>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, 
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Matthew Brost <matthew.brost@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, "Paul E. McKenney" <paulmck@kernel.org>, 
 Frederic Weisbecker <frederic@kernel.org>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
 Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, 
 Uladzislau Rezki <urezki@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Lai Jiangshan <jiangshanlai@gmail.com>, 
 Zqiang <qiang.zhang@linux.dev>, Lyude Paul <lyude@redhat.com>, 
 "Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>,
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Yuvan Shen <yuvi.shen@outlook.com>, rust-for-linux@vger.kernel.org, 
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 rcu@vger.kernel.org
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 11:26=E2=80=AFAM Philipp Stanner <phasta@mailbox.org=
> wrote:
>
> On Wed, 2026-12-02 at 17:06 +0000, Gary Guo wrote:
> > On Wed Dec 2, 2026 at 11:39 AM GMT, Philipp Stanner wrote:
> > > Currently, Rust's RCU abstractions only provide a full
> > > synchronize_rcu(). Many users, however, only want to wait for one gra=
ce
> > > period if a specific grace period has not already passed.
> > >
> > > Add RcuState, an object identifying a grace period, and implement a
> > > method to conditionally synchronize for that grace period.
> > >
> > > Signed-off-by: Philipp Stanner <phasta@kernel.org>
> > > Suggested-by: Gary Guo <gary@garyguo.net>
> >
> > Please ensure `#[inline]` is added as Sashiko points out.
> >
> > Acked-by: Gary Guo <gary@garyguo.net>
>
> Thx for the Ack
>
> in this case inline is kind of non-controversial, but I still don't get
> what the inline-rules are for Rust.
>
> Sashiko-bro for example also wants this to be inline, which does not
> seem reasonable to me for status():
>
>
>     unsafe fn __status(&self) -> Result {
>         // SAFETY: Safe by the function's safety requirements.
>         let res =3D unsafe { (*self.as_raw()).error };
>
>         to_result(res)
>     }
>
>     /// Query a fence's status at the moment of the function call.
>     ///
>     /// If it is signaled, return the fence's result, i.e., determine if =
it was
>     /// signaled with an error.
>     pub fn status(&self) -> Poll<Result> {
>         // SAFETY: `self` is valid.
>         if unsafe { bindings::dma_fence_is_signaled(self.as_raw()) } {
>             // SAFETY: The fence is signaled. The C backend ensures order=
ing.
>             let status =3D unsafe { self.__status() };
>
>             return Poll::Ready(status);
>         }
>
>         Poll::Pending
>     }
>
> In C we spent years explaining to people that the compiler should
> decide what to inline, with only some exceptions. Yet for Rust we shall
> decide ourselves. Why?

We make exactly the same decisions in C when we decide whether to
declare a function as 'static inline' in a header file, or as a normal
function.

Alice
