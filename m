Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD63606A32F
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i+A1nZwM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEE4A10E656;
	Thu,  3 Dec 2026 11:45:46 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33EC210E141
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 11:45:40 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso538384f8f.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 03:45:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796298338; cv=none;
 d=google.com; s=arc-20260327;
 b=i9JhZj2pEe0K+Htw3686J3V3d5aU25aM3x8KPrkz4KjflnpFhDx3alNzpnAIRL9WA9
 B2XLOcWwafJGoc4ZNclxaaPQbD4ZdNArpUTW8sFCN7PqOf9b07toB7XPXOLTRylMU+wv
 W3qYbb99QbckhstKwHXefD4K0X1T4oUAjnWP62YQSJmeWQ97lpbnfTPAZjoPQI6PLeOI
 2t5u85WWwl2GkRSjs0/jUE2FhDeTMUoxxXZM+ePdYYzZMg0j3Onw6JEsNjCAcgrzk4HJ
 TPrP+gTXbDHoAOMntiNwpADvlh1FnQJ3lW3TPjk1NHFZBqMj5HevT2PRYu9hNUbrwSGj
 xU4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=NJrKBLJVBZEdl2Ni62HY76o7dFdG6TItfEIOhHIkwxw=;
 fh=1cLQbmFNvdG1aXrR2/1kPVekR5EPqchDVbfqEh2QqYQ=;
 b=mCl3PiAxDdf09XY0e7N7N3BFe0XzJnExWVpuMd09ps4vQqJmgJFMDVbMxAGUrdXypY
 fhas2VhkJvCoWSdMxYGbw7mKf9UndWd8o/IuxdmLOzv8dHvnciSy1kqZhkjNJv3NFmTv
 aNv+5pxiU6SkTtGo3qhzRBcTL7jThtSKNbqw7OJ6UNnVljLQ2K3H0FWdzdajT+nuumXJ
 e5J4txlUUYURvmFGwEx0h73KHuGxYHivJ6g9+jKhkZRFOqtCxNSdGhak2RaKvDXGR5Zs
 O2FzmR27/UhybLRu3N856Gz4fQDD400tcRdZ5eflMJsM5p4pecoEKOsaYncTewVVNhsM
 j9Vw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796298338; x=1796903138;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NJrKBLJVBZEdl2Ni62HY76o7dFdG6TItfEIOhHIkwxw=;
 b=i+A1nZwMiobSz3dXpBNlsE9HIShIHhuCyV8Gf6bTmHnOIabia560b8EEIY4miiZiVC
 ZdS4Tv02q8mtltn261Re8V4qTk1B9S/BV+0qEVwQfLunOVpWT5U0xSDSbod4SUlqyRh1
 InWFOcjdNEQrlSs4Njwoh10rln1+BDd5AMHPN1O5/n6aZIqlnNEvKdLQPENduEwdLSv7
 jXBcd5i0FbG8mYsqLfFyPiE0FN/hA/bQGUUSGRc4zjsLwk8bo9joEQehXWiE5RXYAVFq
 /GeoIs22sSdLbgr2m8LYCeD0QciA2u/oZLzzudHrEMPtnlVTwfTyiiBwAKD2JZ9hl25U
 AN6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796298338; x=1796903138;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NJrKBLJVBZEdl2Ni62HY76o7dFdG6TItfEIOhHIkwxw=;
 b=xhXS8j5MUmYLnpNOuRX7j3r2l2J3crhgmQv9qy3NIEBdcmV+gvtUoXCKtzwntV6Toz
 HyrmroaeUHM9neo18vVT/6/nt9eHtDRDw+IPmIwCesTqa3YgH2k6oUvcD4NDTkCoryCD
 WhwoJ3pi6N08hbbezdxKoc5w87p4ufB7RYR+RrEWVM7hGKzTApmV85IwQyRYWz/4Ephn
 23ECLCVSGnQvI10P02X3KM+KoAoRfUy1NeKSxCokEbnH+BAhxyeQ7DXq+2oGsgM/cxYQ
 VpWzB9Sp/r7AUPyeu6GY9BRANLX1xuGV/NHzc77G7bF6Nbw92lWqtqeYmt/6Al8vgn35
 3MPw==
X-Forwarded-Encrypted: i=1;
 AL+hErEj6TZD720lUq+dznn2acKh0wd7CkwYYxzZdnCtVKRW2udQ/Xh+qEjo43ZFNiyY952GB7OCRRlMjQo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/oh3VkGo/vZBjoOQJmnCgynP/6xiMTdydQllsjKQDjUtpS/rYL
 ctbG22i3BGBvf+/esGDaJWw5jEr2+3qtFKCBfIeQXOTKRP3XxELJdrPKI0oIiEwAKKSlCfmg/Fi
 W6nsr5Fz0Jv0SJMqYt3eFcDtVVbx+bGOUSyDj+THs
X-Gm-Gg: AZFdTZdY0DR03buVVnFqvmNYoYYzZ8c7dUvIjINn/EJhuKjnWx02+W1shHz0WAPOP/z
 oOBYExcda8JGA8M5U2nKoyCa8zZlWVXGDi/Zs1nROivwnadDiZ+MyEPDb23aA9z6SAt+yEvWdjd
 x01c3G+kGFs7ilU8M1KC5EHixoFSdorsK4WQXR4gbpzQN2ObiPN8jAABnixQt9Y7OhzBiDsK1Pg
 AUEFm3FuCn474XEYd8rm4BXG9ZP74xgcebaD9tI/E/nTLM9KzjwgPsKBQeAMiErmZT5XvN0nI1S
 g9YPjviIcH+HnnKhQcvniVhav0m3I3fZHUm8ao6y2HxESrJHe4d+VA7BosfqRyDtXr+vm4ifZdw
 /5GkI6UbZ2vk6mm/VkZNZx8LJmEuXMw2RENAwhaBb/k7CJ0rjia4CQYGXUXG7xU5/q0lWfI+AsN
 PY+UpX0EM5ij1zGRWKEzDmZ8aB172upHadew==
X-Received: by 2002:a5d:5d12:0:b0:4cf:fdcd:68dc with SMTP id
 ffacd0b85a97d-4cffdcd6b0amr2681184f8f.31.1796298336304; Thu, 03 Dec 2026
 03:45:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202113914.1660411-2-phasta@kernel.org>
 <20261202113914.1660411-3-phasta@kernel.org>
 <DNAETMXKVD6W.235BUDGLHC8QH@garyguo.net>
 <0475e49c9ef2c122f784f2fd449eb48e731ba1ee.camel@mailbox.org>
 <CAH5fLggdaY3dYi3z4N6Woc3sY8f7AuL-BDVag-UqB4d2=OOgfA@mail.gmail.com>
 <cad27a77f8da623920842a4f26e5332b721f71d9.camel@mailbox.org>
In-Reply-To: <cad27a77f8da623920842a4f26e5332b721f71d9.camel@mailbox.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 3 Dec 2026 12:45:24 +0100
X-Gm-Features: Aa3M54rtbwyS3e8mmb9W4tE_zOjB44j1Xx7GgqhfCLlVhoPG2IUun3UV_pcW6ro
Message-ID: <CAH5fLggbfw3xGePN83D=RRsASg341ob5RFhm6adpsK=fcdnqww@mail.gmail.com>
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 12:14=E2=80=AFPM Philipp Stanner <phasta@mailbox.org=
> wrote:
>
> On Thu, 2026-12-03 at 11:41 +0100, Alice Ryhl wrote:
> > On Thu, Dec 3, 2026 at 11:26=E2=80=AFAM Philipp Stanner <phasta@mailbox=
.org> wrote:
> > > In C we spent years explaining to people that the compiler should
> > > decide what to inline, with only some exceptions. Yet for Rust we sha=
ll
> > > decide ourselves. Why?
> >
> > We make exactly the same decisions in C when we decide whether to
> > declare a function as 'static inline' in a header file, or as a normal
> > function.
>
> Then why can't I decide that foo(), despite only consisting of three
> lines, is a slow path, unimportant, can have its own symbol and does
> not have to be inlined?

Generally, the justification for adding #[inline] to Rust functions is
because the Rust function does pretty much nothing else other than
call a C function, so you might as well call the C function directly,
if there's no additional meaningful logic in the Rust wrapper. If the
Rust function does have real logic, it's a different story.

Alice
