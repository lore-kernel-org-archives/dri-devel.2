Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D08606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awAp7/Xi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0ECFD1126C2;
	Wed, 16 Dec 2026 10:09:56 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44B8B1126C2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:09:50 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so1156977f8f.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:09:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797415789; cv=none;
 d=google.com; s=arc-20260327;
 b=WKf4scjaSgHtS5sNykTEBOhB/xZYq7THVdvdjnCwtIsnf7TxOEkZHBZLsu52TkOl7B
 u15PphGo596riXjUBtmM2C/9MUfzBIgMbsTR9TiEyGV/ELj4/qhD/SDgHwL1Vd6ItGKT
 Ba+tRbfPY1AC9SOYUr+8tt1Rab7dNR+/7OPND61IuOCHZBCfihbrK5EiMJhkAOBzWIDH
 1EwCzyeMpnE9xHGpkp6O3e6cuWdLXBWWs3Hx6EAwaa7ArqYB/d+Cl46c7Dju/FS9KqUc
 0BrR5JCky5IJe3lm2W1VS+4+Ya3ekthMJLD5k6Fo43JuB3ikXlHlQGknWgu/31bxSTB/
 yzOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=9K0Ngr/PdgGZGGrn07/xqnF9+aepSXUsDy8cGcdv7xo=;
 fh=HJXzxBVN0/R4AXm/Om7tIVRnxPwLWmCgZtuvbQpIj/g=;
 b=E56W3SWk0D3HQ9pxKBEdIFIkZPZe3bZCvYG2SqA+ciSRJMzxyU/dauvLGFSiVLqRxg
 rD4djnywkL5TNbyXQywg7YD6M3FNti5qCiF84NkoCbw/yLs+rDrRMsPr8u1nAQaz6sqr
 KWtu88XA5HLd6YhtELFWMdHly8dppMsR3X0B+sHn7LVABoQu1hXQXNKPM9mXZ7Fbw6BG
 Oy2mQsH8q8PgNguRv8AIKJUnLaRxZUUVukQm424tjuAcyEilp4kIKyDOUTNvLylnfRC2
 o5wOAfZ5P5H5t0q08Vf5jp5UJbaLqt4FT+q9BuBp75uEN9J+pLG2zhuVBiX1c0z62tej
 aF3Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797415788; x=1798020588;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9K0Ngr/PdgGZGGrn07/xqnF9+aepSXUsDy8cGcdv7xo=;
 b=awAp7/XiIF5lOqWDNTLstUSXsyMW+r4h9K7licEw3gafAUeBVWJzto+DIKkZi3XCEQ
 EjV4mVs45smejQW2H6OVw/7pmrYdkXInUFHH6EAqpLUPiu47MdLzSUODVd2ENceLHB2I
 mmT5MyIIVQHgR0Mmo6RHoNJeT2hPdR/rmtBOpZakCRmhwymrQtJVS6NsKBjDN4GTDZNS
 ol5yKl0FK+8uLjVmp8ZSlZBc4i3ZyILQY9Kt9OSXcmROvKvjGScL2VghxUxwTGd8jOjM
 5vk5BjOX11cTwAUQBKYff1ExczO+DnRC11VMsVXHyJMX6GP/4qSY1ZXcsNA4KyrqEKcd
 X90A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415788; x=1798020588;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9K0Ngr/PdgGZGGrn07/xqnF9+aepSXUsDy8cGcdv7xo=;
 b=OaiFmj9y+JC1cwrT/qw9zAYHfX9B8j2So/uNV00A3JQycQsc+xYPJz0ZjeCpF9JvZs
 rSxPLwTPSkOw21xHvHZD1Kij8+UpGRS592LoMjHmdO5d/1LOGi0YL/6xmewfSEXz6rMg
 cnQAjKQy61nytT/v0PGGYeuseiJoY91zbR50trCwcouAP4UV7SvYpBf+WrEy7s527wAS
 8VIt5I9yMQlnfE0Idwg2FbtsVGx1LIGxj/fiVr7QDjuBC4dAxzxE/SZLnJLz52BUMJ4h
 4siRbK+U/kqJLaOtvWJc8Y3ZkLpeUt5rc9j+6rjmj702M/lKerxk2jZduS6zNY8UoZ1H
 rhAA==
X-Forwarded-Encrypted: i=1;
 AL+hErHy1NLU1e+jawQNxBWF3iObQJrzRlXI9BZObZZG2A59B3H/uDjEZx0iLVlHmmOqQp9WUW0xY35Wr9o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHUWM9rgCjknXtu1HpbOW9ziIZCZaVcD01onv+zwMVK5B39axOE
 xr/6BMnfur7f1gX1OTJeoNFKPIsLmNJoU7vtWkWlwTAgf+Y17vwhD/cC2rQEEZC+L+otLiSiYXg
 HqMGiVrcbbUkYzg2jI6Rb+AF/CB3tN1GAvgebvHJ+
X-Gm-Gg: AZFdTZclNoPIv9HwMSEdByNrxUWp3R9CGkn+aANRdFOzFKKNIQiD09uRD6625IqtWMg
 W/qs9lVNHPTK35HS1alK2MRdhHPwb+e1Ug1/XREXsqra0zSP1avvtVKhdCmDKngVOo+ZCA3BtAe
 v4EGSyyXkYSFzZz0W2V9kv6mCKKJQujFiyhllgLD7pOW13oE42jPv2sURTIV5A+5RczurPO4vrd
 rVdxeCulCikUmv2Ll+QecvXY/jmIfz0y/V7F0rEi+WHUFNJn7pb9CRqzYhuhLc9Mveon2v+KVKk
 oxPgyqxj2PDmLnxIYawDEZi4rG27yYPXer429V9Ia1NQtxIo8D6aqjutVT9xcUUDoeanI9+6+/a
 h9QszbBLh1LHeo3xMYyRcPraxFxKdbxAWciBVj+Iohd1aYNLU+brpNl81RktT7RbSU6ytQPolp7
 tZoiArxrj55lBfw7TLzWNLDllTQ7o6r53K+g==
X-Received: by 2002:a05:6000:388:b0:4d1:41c0:23ad with SMTP id
 ffacd0b85a97d-4ea7f0a83d9mr3199760f8f.24.1797415788047; Wed, 16 Dec 2026
 02:09:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
In-Reply-To: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Wed, 16 Dec 2026 11:09:35 +0100
X-Gm-Features: Aa3M54qRLRaE2EvLLHI7zqoP6ccuxCIRixyoHljQQq7WjtyLo9X3peZw94RHamA
Message-ID: <CAH5fLggYrSxfXnhf18ujjkD+uxZGZUFwkV0pzQ+fdH1J1RX_Sg@mail.gmail.com>
Subject: Re: [PATCH 0/7] rust: drm: add bridge abstractions
To: Albert Esteve <aesteve@redhat.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, 
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Igor Korotin <igor.korotin@linux.dev>,
 rust-for-linux@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, mripard@kernel.org, 
 luca.ceresoli@bootlin.com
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 9:44=E2=80=AFAM Albert Esteve <aesteve@redhat.com> =
wrote:
>
> Hi,
>
> This series adds Rust abstractions for DRM bridges, both the consumer
> side (attaching a registered bridge to an encoder chain, reading EDID
> data, filling connector modes) and the producer side (registering a
> bridge driver and its callbacks).
>
> It replaces the panel abstractions series [1]: with every panel now
> embedding a drm_bridge [2], drm_panel_bridge_add() and similar are
> deprecated (see Documentation/gpu/todo.rst), so investing in a separate
> Rust panel API is no longer worthwhile. Thus, the panel series is
> dropped. Panel drivers that need a device-tree handle can use
> bridge::Bridge::from_of_node() once this lands.
>
> Rob Herring's comment in [1] was addressed in patch 1: Rust
> treats struct device_node as opaque from the start, with no safe
> public raw-pointer escape hatch.
>
> Patch 6 derives drm_bridge->ops from the hooks a BridgeFuncs
> implementation provides, so a bridge cannot advertise an operation
> flag without implementing the corresponding hook. The mandatory
> atomic state hooks are always wired to the C helpers, as
> drm_bridge_attach() invokes them unconditionally through
> drm_bridge_priv_state_funcs. The atomic callbacks do not expose the
> struct drm_atomic_state parameter yet; bridges that need to inspect
> the atomic commit state cannot be implemented until bridge state
> support is added.
>
> Every commit compiles standalone and the KUnit suite in patch 7 runs
> green under tools/testing/kunit/kunit.py.
>
> LLM agents were used for reviews and helped in planning and testing,
> but a big part of the coding was first written manually, based on prior
> panel series.
>
> [1] https://lore.kernel.org/all/20260817-drm_panel_bindings-v1-0-1f974508=
a31c@redhat.com/
> [2] https://lore.kernel.org/all/20260916-drm-bridge-every-panel-v3-0-83af=
b4f1a707@bootlin.com/
>
> Signed-off-by: Albert Esteve <aesteve@redhat.com>

What is the intended end-user of these abstractions?

Alice
