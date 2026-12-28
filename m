Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBD2606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPX6BU8G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FB6910F000;
	Mon, 28 Dec 2026 17:14:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52AAA10F000
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:14:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C410D6021E;
 Mon, 28 Dec 2026 17:14:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BDF41F000DE;
 Mon, 28 Dec 2026 17:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798478073;
 bh=Ssb+rqt+nIfmhl2T9Q5rgJzoir7IPoRBXqMJQbUdmSg=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=UPX6BU8GX4kmiNgr2XH5aa4l3W68zLD87STjzs0bp4CT0FvoLTMIgEM49PUKFDYhf
 Khx/a2Xz1KsuciMuqdSmzYmQhHEe3jVGIFDOFK81V0ScUmA/MmvbHZJb9AWAnlXo9x
 1cDsdv8bOnEu2ukQQS/3wwn1lBknA1Nkm/mr0gSWRBEE3z2iSkW5M9FCcitSCVMZy5
 Dy06gl9jifC1WGj1z6xBJep7ZCUpyywKf6skDQdqShyGMVlIKQvZmHKmt+mRdgD+ds
 FnHKMWuor3rnTKvf+ew2c2GDUuowC6QYoNy8AZrZ5s+E1ZZtxgnBXTYKH2Ey/1FfWO
 H7d/CB7ICgB0w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 5/9] rust: DmaFence: Replace call_rcu() with
 RcuState
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Philipp Stanner <phasta@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Matthew Brost <matthew.brost@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, "Paul E. McKenney" <paulmck@kernel.org>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
 Joel Fernandes <joelagnelf@nvidia.com>, 
 Josh Triplett <josh@joshtriplett.org>, Uladzislau Rezki <urezki@gmail.com>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
 Lyude Paul <lyude@redhat.com>, 
 "Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 rust-for-linux@vger.kernel.org, linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, rcu@vger.kernel.org
In-Reply-To: <20261222101534.620641-7-phasta@kernel.org>
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-7-phasta@kernel.org>
Date: Mon, 28 Dec 2026 14:12:47 -0300
Message-Id: <179847796786.342738.8838317351324631669.b4-review@b4>
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 11:15:31 +0100, Philipp Stanner <phasta@kernel.org> wrote:
> [...]
> We can satisfy the grace period requirement in a safe yet performant
> manner through RcuState, which only waits for a grace period if the
> specified grace period has not yet passed.
> 
> We can exactly identify the right grace period by creating the RcuState
> in DriverFence::signal().

See my comments in the previous patch, they directly affect this one.

>
>
> diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs
> index d70cfcea94bb8..9028254f1e073 100644
> --- a/rust/kernel/dma_buf/dma_fence.rs
> +++ b/rust/kernel/dma_buf/dma_fence.rs
> @@ -245,15 +245,10 @@ fn drop(self: Pin<&mut Self>) {
> [ ... skip 10 lines ... ]
> -        // Wait for the RCU callbacks in `DriverFence::drop`.
> -        rcu_barrier();
> +        // If a DriverFence signals without doing a synchronize_rcu(), and a
> +        // fctx drops immediately afterwards, then backend_ops still accessing
> +        // the fctx might run into UAF if we don't wait for them here.
> +        synchronize_rcu();

Should this use the same RcuState trick as fences?

Tyr has one context per queue, and creating and destroying groups is
userspace's decision, so "not a hot path" is not really up to us, IMHO.
Sure, sane userspace will hardly run into this, but I don't think that is much
of an argument?

Plus, the mechanics seem to be pretty much in place with RcuState anyway,
it would be mostly copying that pattern here I think.

-- 
Best,
Daniel

