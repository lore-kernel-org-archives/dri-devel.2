Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF15606A684
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gz2eCXZE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 88DF010F234;
	Mon, 30 Nov 2026 16:04:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2A0710F20F
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 16:04:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A024A4357E;
 Mon, 30 Nov 2026 16:04:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D35591F000C1;
 Mon, 30 Nov 2026 16:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796054653;
 bh=bH4zdW1Q0oc1nKF8sCbANjZ6w9t1BZKnu2hQDEmcLWo=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=gz2eCXZEYAuEPvF4dIldxiyg5pyPN4l1HS71h45IOJ5cSQRH7yU7hVT/c/IuX3Kd6
 202FLbDYp/ZZ0wrFhv0tTEJkLe5e9E2KjDIwV3MGpPr/UL7HOt3OmB7LaglxS+tyXf
 xFe0Ye2Elx0d2kt+KxP9RRgkbhTodD36VH2kozTd0Yibvz6RJSVBdjxf9qthT7rVfG
 pm5Gur+5+ZNRrPFr2wi69Ckb/xx66v0GO3lrH8t5V8fdnXQjSU/PaU4kU23LCKlF61
 2hSnmIAQjNm+FFUuJb1E8oxxW/L5JglbDSDD1EWfHOE0BYPaeAo1u3ejMXElLwGSaB
 I2MEIWif0OZvw==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
 by mailfauth.ams.internal (Postfix) with ESMTP id 7F0E9198003A;
 Mon, 30 Nov 2026 11:04:10 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
 by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 11:04:10 -0500
X-ME-Sender: <xms:ep4Na6owCnkUVneNk1HUGAxGw1S0kv9QLEVc1lw4SONW3F0Q3jnx_Q>
 <xme:ep4Na-KTZkTVvmrZuFa829tWg9PvBEtJ4xvZo07mPGlXPw6mzPhOUog0G-O7C0yQm
 vjcWxn8Jg-Q3cVzqEYMB6Wv7bKe8RiAp8NS-2GqbuY4nwIpSWPnB8k>
X-ME-Received: <xmr:ep4Na3ia_PqZ9J6Vi31q9wKm1iTHX4AFS351dBxfp0vnjy_eDNqGs4uu6pWyhslPE8qP>
X-ME-Proxy-Cause: dmFkZTFtZbVKawsmWIXjC2mBScwa1noOYCyok/DosJXf/2U/JD437MdKBDlc+Cqr2e2osV
 EfOlYYO0qrWyzu+df2vjciCABKBuBzJbVuD6LXn1RC4zz5pbmIlelgNrJg6SZP+uSE4jyO
 8ZipJRbSjOtbq5jPnKD+pklhaZcRsR1LZoXP6kBr7S+8/zlsqdXnUgr7iZvgDTP2ZuK+Qp
 WxqVNVOcuioSwgFr0WMnkqYd+v2eUZOVDnCloTweMroCS/g9fOjv24J+UmIWkNkn+ZZzzJ
 Q8rV/miVZRG02Fxz5elbXA7oeZsq7n3bHqeMnQYwOTLJcyLdUV9d0j4loehgCpxufb8FIG
 hFt8Ydt3iSNkH2QTCpz+lDReAp420sfXWIOjAhe35vF3S6a8O7UPvDLkX3cC3Z6dh4hABI
 bymuFk0+eVYfGdBzfCH+YmtAmIaEYe12s1OX+hNun9C6giWzb0PzWbZfGJ9w/RH7YbRI5j
 CKbKEOpkHgOtmIYITOEiuNyU8vz2ywosR1WvEdMQNKnkVV4MGBkg9vSB1XhJKnPz3NB1VM
 rBXb0KwDTBej/my6sfeXl4QlRx8HOdBGCCqByzBqtClLiX+tCBV5MCRxbSfThvfRvyKhi7
 KpEeyyUzXW9j8GZdjxN9bI5jxJiNziMAUnV5YD3gdBNpjz4xI7mNuWvF2Xyg
X-ME-Proxy: <xmx:ep4Na39UrOKgjSLOD_RNFemD-4shzKHrmfFfFykGHfQC-2MB2rvX6g>
 <xmx:ep4Na7rKVGJUKM1DrMUG0ui_QJHo3_Z1gjsWNJlppprTuI6jxotWdQ>
 <xmx:ep4Na8N2W1GQFVh5IbhV3KXtQAfx_oQxhB9nWpBN0tuXLWpe9dDW3g>
 <xmx:ep4Na54gTHvT8c7o5hsWAYgnu4QDuHENrvJtilfj1DGiCXtxS-8c8g>
 <xmx:ep4Na4UpT6yYNnRE-c_i2ZMzZrWKb8MoAaryQZhcMvKe0N90DOwfviWy>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 11:04:06 -0500 (EST)
Message-ID: <f907a15f-0c88-4c5a-80e8-c11ee90557ac@kernel.org>
Date: Mon, 30 Nov 2026 17:04:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl
 handlers
To: Gary Guo <gary@garyguo.net>
Cc: Janne Grunau <j@jannau.net>, Alice Ryhl <aliceryhl@google.com>,
 Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
 <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com>
 <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
 <CAH5fLgjSH9nB7G-90HW97K-J0KuwSa6XpP0tVq67czNbYeCQnQ@mail.gmail.com>
 <20261130141927.GC41778@robin.jannau.net>
 <DN8NMBGU6CQC.2YBONZV859BTY@garyguo.net>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <DN8NMBGU6CQC.2YBONZV859BTY@garyguo.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 4:35 PM, Gary Guo wrote:
> I asked a clanker to search for the codebase (and I verified), and there're a
> few ioctls that return non-zero on success:
> 
> - DRM_IOCTL_I915_PERF_OPEN -- returning a file descriptor
> - DRM_IOCTL_I915_PERF_ADD_CONFIG -- returning a OA config ID
> - DRM_IOCTL_XE_OBSERVATION -- returning FD or OA config ID
> - DRM_IOCTL_MSM_PERFCNTR_CONFIG -- returning a FD
> 
> All of them are driver-specific ioctls and according to the clanker none of the
> core ioctls return non-zero on success (unverified). 
> 
> I think we can define a trait for allowed return values perhaps? Initially just
> implement it for () which converts to 0, and we can add more when it's needed in
> the future.
I think we should keep it simple and just return Result for now; it seems unlikely
we ever need something else.
