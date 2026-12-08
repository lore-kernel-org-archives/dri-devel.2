Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6807606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISG4m4H/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E14510FB84;
	Tue,  8 Dec 2026 15:28:18 +0000 (UTC)
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com
 [209.85.167.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA05510FB73
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 15:20:33 +0000 (UTC)
Received: by mail-lf1-f41.google.com with SMTP id
 2adb3069b0e04-5c39b7b65c3so224681e87.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 07:20:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796743232; cv=none;
 d=google.com; s=arc-20260327;
 b=Jk6DNhi9LgnshL+PxiF0g8DifBErK9Rqn9H1VI4iq4k8iWg8ZmXSHeFUA9PaUJXpdI
 10WdyUWrRCP585VS3LLAKNpLE+1eK6vijHgRYwkQS7mN8I0kxGxJFjtJPLWBqs931SIk
 vytxjMVLAnqV5FZIkKjIFadldpSzqYFITmkSdPayR2L1zmkD6RHPOIDLOeCtyF4ODVDl
 s4YdKc+rV0HNR5k94t42JIczzvDoCAD4flp3c8Z1N9QNwst14KQTI6iK0BPPBX8zCyTo
 LbLaHdszlazNGjtX7MQnzWDcIXWMWkr9XTfhovbjq15qcclp/aio3gckHOuWV0rk5UTi
 ntzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=UIsw8jLJswfrm3zaEABZLE7MPNm2iu579KQzCrZ/yTM=;
 fh=P73z44f4U5f7duLC6Cs7lg05k2K4uCkEd4LolExiNVk=;
 b=Xxt7zkjpH6wDGmlYCQYTlM2owAUagqb9zqer7px2nG24QO/pLKP5NndGgZGPZDGXqj
 sfOxyZ8gZ7cd9VyBXrUNtIkDwtk209iOiN9qjyNsz6tTvWA0saFFBVWQVIcb5EXa8snh
 Tpsmv1oIBCPwo6dIEsYmZnScDYCbOkbeDWMfPKcenx9NewfbbC5aH4ncMV5MLizvHfTa
 JRT6oY5Tgzzmb+aa7uWox6NC51CqruE5ta2+/Kbe/8hhsPTAy6kYnxN/yjYAaOPyG/Jy
 ui9y6obWKxYySs5bh5e/yHjF3+feFyvWvvV6h6VaTQ9u2jny2gL+LO+DRQTDUdSG6b+O
 pNEg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796743232; x=1797348032; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UIsw8jLJswfrm3zaEABZLE7MPNm2iu579KQzCrZ/yTM=;
 b=ISG4m4H/2KIEy5m9j128VmDD/n27ul8z04WFDXLHaVApUZK3iDfbB/mzcCsAs79knE
 mcVZI5hc8D2nqBKiqcH8FX9HrPSmxwGtJcrTrvpelToNp3mcvtIBZmQ4z/BstQA1DmMr
 OAs1r71xtPAive3Em8cYGvWaV4ieCDODkHgwbZNh0duPqGVmNc0+D3YIGxQSyrz3vupU
 /n4U4iJhYI4Na+Hi4sZQc2kJPanRQEL9mEgW7BUXmYcOQcKp19M4pNCNOCBCUdehC4Pz
 eNMEYaKAo2/fTVaryH3CHT4Et6o4Ua8HjAfSHCOnzURItAyxVioN0csgKXGvJy9Ec15D
 swYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796743232; x=1797348032;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UIsw8jLJswfrm3zaEABZLE7MPNm2iu579KQzCrZ/yTM=;
 b=i939NADfh+OURcJFeJsxcTcz7N8jGPpVlZC6AoOC9JJPcF0CWvOsCzqBO2PdJV0Zgi
 eYUlIqG4lNN9jO23cF+auUdyrBv8o3/HVNtiMGSLyrT5dN+RdRmEQv6H09aY+uVLB8f7
 KgB2dxWvzFr+LDtZSgIT9oBD/Epw91qTnPI3PXsRUKeaMznvykRd9VC2eowi4Iqtq4gs
 cMvrQKVazKH9sHZDsJwEZF9Hn9+E0pDN468oj32V0Ybf7lofzqisJm4jEoE75psjKTLq
 +0pNFOzcD1QcPjigC9ae+6fBwiDVhMHOK3mgmDXbi0Woo+iJwlDGn8I2sMhm9aBKDzPq
 flHw==
X-Forwarded-Encrypted: i=1;
 AL+hErFVLB7H5Uk6RTA4NvLBQ+PE1f2WJuhYYPCiJe6N5uEx3XI+1/6Iy47RxkSL60eNtKa797z7Y1qv5RY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGHuMYXnLLI47o+gkW/Ue+A0TEAoq/XDm1PIAdppw0u5VLw0ncH
 EAPzjT4fLBwNvF4et2Ti+8dn3fB7g4K1Jdbbdg+yEmrREn6oegTuqydcOSDP3/Vw/8FM4zXcjhu
 LN2sw3yvC5fX086MUkilxCXM0iVz7co4=
X-Gm-Gg: AZFdTZdx8Dc/cPwdFPqOxz8/BcSDefW6J1Dd3/UDIGfHppJ2MA+2rLP39qd+mdywxSH
 B/RHjQDWxGVvqWPy84DcKi1hHvg8TkV/nWGERuiwcP/jala9bhHeyyQGlwHuKR1d8wxQTfrCOit
 TXgHiV5KqcYH9tgarDiJkDIwtmmtkMP2Q9XuchVe8k9nBtDoiqg13KUcMFTlFN2JuoARlAKGstJ
 5pNUOy3W+5AsbBX37h46JwtERzQj7Nv+KnOXO0dbkITBO0tQUWguWzsXah99LdUlOpqS9MyJZB7
 4+C6Q1b9M9VO3+nZcB+SAZE+o53r6SbDvJ59gbGHDKL+jSoSF/UVN9i1RM3cPKrsZlP+wFrlTu/
 IFosdpPLY++e5k2AFrblMmcxqNfw7lW2pq7QY7IttrSrKm58JoeK8xyAJruY5+1t2eFiU2xEVOh
 5B0m32VzBhC/sVPAUll/GgllgLHIg4Z03vdEjN9tFAtHogd+360z9xiK5PBGUSELk2oDXB/v2Vm
 cXKR1FGLXnw8mlEgKKlziU318/R2WCYZkVoNbDDqDTjq4989zM7IEmx8iDWVDccGf8usuk=
X-Received: by 2002:a05:6512:2312:b0:5c3:a067:567e with SMTP id
 2adb3069b0e04-5c3a0675909mr2000439e87.5.1796743231849; Tue, 08 Dec 2026
 07:20:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204034830.117532-1-michaelkongboming@gmail.com>
 <axQVXbwbR-U8aMIp@yury>
 <CAPmuOwBgk9Nkvxw=oHfr9zXwzS3NWSNvSM6_5G-Q9Ji6w6D2uQ@mail.gmail.com>
 <DNFF0QTH8LDF.19U1486HZMO7R@nvidia.com>
In-Reply-To: <DNFF0QTH8LDF.19U1486HZMO7R@nvidia.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 8 Dec 2026 16:20:20 +0100
X-Gm-Features: Aa3M54rhknnmj3nsrO_gsVir_hWBzzOXy7JJPmr5CySkt1GC-pprutsLHdGYy_M
Message-ID: <CANiq72nu9aMzB887LM+vvnVhmtXCUn8NYA2n=TMdTD8_kji=zg@mail.gmail.com>
Subject: Re: [PATCH v2] rust: bitfield: implement compile-time bitfield!
 overlap check
To: Alexandre Courbot <acourbot@nvidia.com>
Cc: Boming Kong <michaelkongboming@gmail.com>, Yury Norov <ynorov@nvidia.com>, 
 rust-for-linux@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net, 
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Yury Norov <yury.norov@gmail.com>,
 Boqun Feng <boqun@kernel.org>, 
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jakub Kicinski <kuba@kernel.org>, 
 Alex Deucher <alexander.deucher@amd.com>,
 Andrew Morton <akpm@linux-foundation.org>, 
 Jens Axboe <axboe@kernel.dk>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org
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

On Tue, Dec 8, 2026 at 3:19=E2=80=AFPM Alexandre Courbot <acourbot@nvidia.c=
om> wrote:
>
> In practice, we currently have 2 structs with embeddings out of 234
> bitfields/registers in the code, and zero pure overlaps.

Agreed, if those are the numbers, then both should be tagged.

...unless we know they will not scale like that in the future. Perhaps
Yury is thinking of other use cases where embedding is very common?
Still, even then, we could introduce later on a way to allow embedding
by default within a particular type for those use cases, rather than
allow it globally for all bitfields.

Cheers,
Miguel
