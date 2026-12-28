Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C510C606A684
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDMPtVfz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47DA210EFF4;
	Mon, 28 Dec 2026 17:14:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 13AD310EFFE
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:14:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8693F6021E;
 Mon, 28 Dec 2026 17:14:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B0A11F000DC;
 Mon, 28 Dec 2026 17:14:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798478062;
 bh=ckbOua9DSPwjZEKPB4v4hYghWbbQqTUGsCDLz2R46LA=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=QDMPtVfzRQ9GdnGlfT6/H6+jRCfYOYg50p2bSexaG3+SROxgnzaMyi9uxBL8M4dIC
 YOQmJNVCZ/kYDIbEr+hb3Y3eH+RW8B/8cOrxW1wfKsPeleuE5VfhXvFqd6Ogz4lZeq
 +tkaNPJl3+7iaLnGcAlNyBj6wh+8Lt9hxj7Gh7uO/DTJsWgXtlVqGWEn14UYQ8+KP6
 ZhLyNPcnFrmI/EXIALhnnBBBW5MvmTsAHwZvZjdczMqB2/01ld9Nb2tui1/e7WSdM8
 re8cu1Lz/koIpF9cqefJg72IlFHf2qruiVC4GgkFLVThM4IeIU76/h9SkWMjbJ0yTB
 0pxcyp2JdB1/w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 4/9] rust: DmaFence: Don't drop on signal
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
In-Reply-To: <20261222101534.620641-6-phasta@kernel.org>
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-6-phasta@kernel.org>
Date: Mon, 28 Dec 2026 14:12:47 -0300
Message-Id: <179847796785.342738.3080314563730035721.b4-review@b4>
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 11:15:30 +0100, Philipp Stanner <phasta@kernel.org> wrote:
> [...]
> What is decisive is that a) all fences signal and b) they only drop no
> earlier than 1 RCU grace period after signaling.
> 
> Don't drop a DriverFence on signal().
> 
> Signed-off-by: Philipp Stanner <phasta@kernel.org>

How about this?

pub fn signal(self, res: Result) -> SignaledFence<'a, T>

pub struct SignaledFence<'a, T: Send + Sync + FenceContextOps>
    { data: NonNull<DriverFenceData<'a, T>>, rcu_state: RcuState }

This still doesn't drop the data on signal(), the caller can do that later.

Sure, the C code is already robust against double signalling, but I think
that encoding this in a type is advantageous regardless. First, it gives a
home to RcuState, so the UnsafeCell<Option<RcuState>> from the following
patch is gone. Second, it avoids the "has this signalled yet?" checks in
DriverFence, and likely simplifies DriverFence::drop().

I think you can easily store that in the job, i.e.:

enum JobFence<'b, T: JobQueueOps + Send + Sync> {
    /// The job has not been submitted yet, so it has no fence.
    NotSubmitted,
    /// The job has been submitted and its fence has not signaled yet.
    Pending(DriverFence<'b, DriverDataWrapper<T>>),
    /// The fence has signaled. This keeps the job's data until the job drops.
    // Never read, only kept for its drop.
    Signaled(#[expect(dead_code)] SignaledFence<'b, DriverDataWrapper<T>>),
}

And then, on JobInternal:

fn signal(self: Pin<&mut Self>, res: Result) {
    let state = self.project().fence;

    match core::mem::replace(state, JobFence::NotSubmitted) {
        JobFence::Pending(fence) => *state = JobFence::Signaled(fence.signal(res)),
        _ => panic!("job has no pending fence"),
    }
}

Thoughts?

-- 
Best,
Daniel

