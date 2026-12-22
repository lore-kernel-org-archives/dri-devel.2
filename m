Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8EE606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwlp+7s0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 564AE10EE5B;
	Tue, 22 Dec 2026 10:36:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D071910EE5B
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 10:36:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E6C16601CC;
 Tue, 22 Dec 2026 10:36:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62F5C1F000D9;
 Tue, 22 Dec 2026 10:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797935776;
 bh=20ZQ/yxXfqLWvKWWQ6yRG+sQbW56DtboFIRoV2zp42Q=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jwlp+7s04W0LPOSGYq4lq3vPY2oOwP7cnihUaGIMzmdcsgYj1QfEBoER5XnrJQy0O
 xwB5T1Ip/JVKfQG4sC1+4sdjf6gcvyUKGpyGIV8WAkOIuqtwqjp4FOWadJmQQ2Ek9e
 mMkVfNIyoOOVF7mb/TRlANFRfOTJQm3XpBf5VS7E9aI9Obz8k3IRDOOGwwAOLopErU
 n3ltVvrBB55TiNCmqPRenGcfDketMKm1P03HZKzedtF0cTeR+Qnhlwbh8SbtvdmPbT
 KRcOQ2lF+qwsm9XMQfeFAnsWK57zY3/uKr0+TZxBLsnnl2f1SMTttW5Qx+1Ytv6OK4
 FAi/lcVjH+7lQ==
Message-ID: <sashiko-outbox-284150@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 8/9] rust: drm: Add JobQueue
To: "Philipp Stanner" <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org, ojeda@kernel.org,
 gary@garyguo.net
In-Reply-To: <20261222101534.620641-10-phasta@kernel.org>
References: <20261222101534.620641-2-phasta@kernel.org>
 <20261222101534.620641-10-phasta@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 10:36:16 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 18 potential
issues to consider:
- [High] rust: drm: missing Signed-off-by trailer for Co-developed-by
  co-author
- [High] rust: drm: JobQueue::drop() does not synchronize with
  DropWorker::run()
- [High] rust: drm: Job::submit() aliases Pin<&mut Self> in set_error()
  and drop()
- [High] rust: drm: fence signaling and job drop under SpinLockIrq in
  JobQueue
- [High] rust: drm: missing static bounds on JobQueue enable UAF on leak
- [High] rust: drm: dangling reference UB and u32 wrap in
  Job::add_dependency()
- [Medium] rust: drm: dangling &JobQueue in DependencyWaker on forgotten
  Job
- [Medium] rust: drm: signed i64 cast of u64 capacity in
  RunWorker::run()
- [Medium] rust: drm: unscheduled DropWorker on RunWorker::run()
  completion race
- [Medium] rust: drm: unsignaled waiting_jobs and serial RCU waits in
  JobQueue::drop()
- [Medium] rust: drm: missing Release-Acquire ordering on nr_of_deps in
  job_queue
- [Medium] rust: drm: per-context workqueues and Srcu allocated in
  JobQueue::new()
- [Medium] rust: drm: RunWorker::run() fails to wake drop_worker for
  raced jobs
- [Medium] rust: drm: RunWorker::run() does not re-check parked inside
  waiting_jobs loop
- [Low] rust: drm: commit message misstates where non-Drop jobs are
  dropped
- [Low] rust: drm: swapped pin-init uses attributes on JobQueue workers
- [Low] rust: drm: missing inline attributes and broken dma_buf doc
  links
- [Low] rust: drm: spurious worker wakeups and retained dependencies in
  job_queue
--

commit ccafe19e48ad79fdf5c096561fe33da1ae2b18bc
Author: Philipp Stanner <phasta@kernel.org>

> rust: drm: Add JobQueue
>
> JobQueue is a pure Rust component that handles job submissions for GPUs
> with firmware scheduling, i.e., GPUs that support one exclusive ring per
> execution context.
>
> JobQueue's primary task is dependency handling, where the user can set
> dependencies, each in the form of a `dma_buf::Fence`, on a job and then
> submit it to the queue.
>
> Jobs are being run in FIFO order. Only jobs whose dependencies are all
> fulfilled are run, otherwise the JobQueue pauses.
>
> A core design principle, just like with DmaFence, is to avoid all
> allocations in job submission paths, since this runs danger of
> deadlocking. For the same reason JobQueue's run_job workqueue is
> reclaim-safe.
>
> Another design principle, new when compared to the older drafts, is the
> ownership relationship with fences:
>
>   1. The JobQueue owns the FenceContext exclusively.
>   2. Jobs are created on the JobQueue, ensuring correct fence sequence
>      number ordering.
>   3. Jobs own the respective DriverFence.
>   4. Jobs are owned by the JobQueue.
>
> Consequently, a driver can only interact with fences and FenceContext
> indirectly through the JobQueue, and can also only complete jobs (and,
> hence, signal fences) through the JobQueue.
>
> Like drm_sched, JobQueue currently does not take errors set on job
> dependency fences into account. The reasons are that only all
> dependencies being signaled is decisive for memory safety, and that we
> would first have to establish what the semantic meaning of fence errors
> actually is. That's especially difficult when you consider that fences
> can be shared across drivers. Nevertheless, it would be doable to inform
> drivers through their run_job callback that this particular job has
> failed (but signaled) dependencies, and then allow the driver to make a
> decision on how to proceed (i.e., ignore or kill JQ).
>
> When a job shall be run, both its JobQueue::data and Job::data get
> borrowed back to the driver, together with the sequence number of this
> job, so that it can perform the appropriate interaction with the
> hardware.
>
> The RunWorker runs all ready jobs based on a credit count system, so
> that run_job() is infallible. A separate worker drops jobs (and
> their fences) that are already completed, but only if the user's payload
> data actually requires Drop. Otherwise, jobs are dropped by the
> RunWorker directly.

[Severity: Low]
Does the commit message accurately describe where non-Drop jobs are dropped?
In the normal completion path, JobQueue::complete_jobs_up_to_seqno() drops
non-Drop jobs inline while holding inner's SpinLockIrq (typically from the
GPU interrupt handler); RunWorker::run() only drops them directly when it
races with completion.

> Data left over by the workers drops together with JobQueue. For this
> reason, and because a JobQueue owns a FenceContext, it must only ever
> be dropped in process context.
>
> Signed-off-by: Philipp Stanner <phasta@kernel.org>
> Co-developed-by: Gary Guo <gary@garyguo.net>
>
> (^ waiting for Gary to sign-off)

[Severity: High]
Per Documentation/process/submitting-patches.rst, Co-developed-by must be
immediately followed by a matching Signed-off-by from Gary Guo, and the
submitter's Signed-off-by needs to be last, with the draft note removed
before merging.

> diff --git a/rust/kernel/drm/job_queue.rs b/rust/kernel/drm/job_queue.rs
> new file mode 100644
> index 0000000000000..9fd5c18305b0d
> --- /dev/null
> +++ b/rust/kernel/drm/job_queue.rs

[ ... ]

> +//! JobQueue abstracts the entire handling of [`FenceContext`] and its
> +//! associated [`dma_buf::DriverFence`]s for the user.

[Severity: Low]
Will rustdoc be able to resolve dma_buf::DriverFence (here, on
JobQueueInner::drop_list, and on JobQueue::fctx) and dma_buf::Fence (on
Job::submit)?  This module imports DriverFence and Fence directly from
kernel::dma_buf::dma_fence and never brings dma_buf into scope.

Also, small forwarding wrappers and accessors in kernel crate abstractions
(such as UniqueList's methods, DriverDataWrapper::deref and new, and
JobQueue::deref, id, park, unpark, and set_error) should be marked
#[inline].

[ ... ]

> +impl<'b, T: JobQueueOps + Send + Sync> FenceCallback for DependencyWaker=
<'b, '_, T> {
> +    fn on_signal(&mut self, _res: Result) {
> +        // Last dependency kicks the worker. This cannot cause UAF on JQ=
 if the
> +        // associated job was forgotten because only submitted jobs can =
reach 0.
> +        if self.nr_of_deps.fetch_sub(1, Relaxed) =3D=3D 1 {
> +            // The drop-order of JobQueue ensures that all DependencyWak=
ers are
> +            // cancelled before the JobQueue itself is dropped.
> +            self.jq.check_start_run_worker();
> +        }
> +    }
> +}

[Severity: Medium]
Does Relaxed ordering on nr_of_deps provide a happens-before relationship
between dependency fence signaling and T::run_job() on weakly-ordered
architectures?

DependencyWaker::on_signal() and Job::submit() both decrement nr_of_deps
with Relaxed ordering, and RunWorker::run() checks it with load(Relaxed)
before releasing inner.lock() (Release-only) and calling T::run_job().
When RunWorker::run() is already looping over waiting_jobs, or when a
dependency signals before Job::submit() decrements nr_of_deps, T::run_job()
can observe stale memory written before the dependency signaled.  Using
fetch_sub(1, Release) paired with load(Acquire) establishes the needed
ordering.

[ ... ]

> +    pub fn add_dependency(&mut self, fence: &Fence) -> Result {
> +        self.inner.as_mut().with_project(|job| {
> +            // If the registration below gets registered successfully, a=
 signaling
> +            // fence will decrement the atomic. That could race. Thus, i=
ncrement in
> +            // advance. Ordering is ensured thanks to the dma_fence back=
end.
> +            job.nr_of_deps.fetch_add(1, Relaxed);

[Severity: High]
Can unchecked u32 addition on job.nr_of_deps wrap around and break the
dependency count guard, and does registering DependencyWaker here violate
FenceCallbackRegistration::new()'s no-leak safety contract?

If 2^32 - 1 unsignaled dependencies are added, nr_of_deps wraps to 0,
allowing RunWorker::run() to dispatch the job early or allowing
DependencyWaker::on_signal() on a forgotten job to dereference a freed
JobQueue.  In addition, storing jq as &'b JobQueue<T> inside
DependencyWaker makes forgetting an unsubmitted Job immediate undefined
behavior when the external fence later signals and passes &mut
DependencyWaker with a dangling shared reference to on_signal().

> +            let dependency =3D try_pin_init!(Dependency {
> +                links <- ListLinks::new(),
> +                // SAFETY:
> +                // We do not satisfy the *precise* safety requirement of=
 not
> +                // leaking the registration - because the job (`self`) c=
ould
> +                // indeed leak.
> +                //
> +                // However, it is still safe because the registration li=
ves as
> +                // long as the job, whose atomic nr_of_deps can only rea=
ch 0
> +                // after the job was submitted, thus, preventing UAF on =
the
> +                // JobQueue.
> +                registration <- unsafe {
> +                    FenceCallbackRegistration::new(
> +                        fence,
> +                        DependencyWaker {
> +                            nr_of_deps: job.nr_of_deps,
> +                            jq: job.jq,
> +                        },
> +                    )
> +                }
> +            });

[Severity: Medium]
Can an unsubmitted Job be forgotten via core::mem::forget() without
triggering FenceContext::drop()'s forgotten-fence panic, leaving a dangling
&JobQueue<T> in DependencyWaker?

Because an unsubmitted Job only holds a DriverFenceAllocation and has not
called new_fence(), fctx.nr_of_unsignaled_fences stays 0 and JobQueue drops
and frees cleanly.  When the dependency fence later signals,
dma_fence_callback() invokes DependencyWaker::on_signal(&mut self, ...)
with self.jq pointing to freed memory, which violates Rust's reference
validity invariant even when self.jq is not dereferenced.

[ ... ]

> +    pub fn submit(self) -> ARef<Fence> {
> +        let jq =3D self.inner.jq;
> +        jq.with_inner(|inner| {
> +            // SAFETY: this is a lifetime transmute from `Job<'queue, T>=
` to
> +            // `Job<'fctx, T>`.
> +            //
> +            // `job` internally holds a reference to `JobQueue`, while w=
e are
> +            // now moving `job` into `inner`, which may borrow from `fct=
x` but
> +            // not the full `JobQueue`. So on surface this would be inco=
rrect.
> +            // However, as we drain `inner` inside `JobQueue::drop`, the
> +            // reference is gone before any field is destructed.
> +            let mut job =3D unsafe { core::mem::transmute::<Job<'_, T>, =
Job<'_, T>>(self) };

[Severity: High]
Does erasing the borrow of JobQueue<T> here create mutable/shared aliasing
undefined behavior when JobQueue::set_error() or PinnedDrop::drop() runs?

Once submit() returns, safe code holding Pin<KBox<JobQueue<T>>> can call
set_error(mut self: Pin<&mut Self>, ...) or drop the queue, creating an
exclusive &mut JobQueue<T> while submitted jobs and active DependencyWaker
callbacks still hold and dereference &JobQueue<T>.  In PinnedDrop::drop(),
waiting_jobs is not dropped until after self.park() and after signaling
running_jobs, so a dependency callback can also re-enqueue run_worker after
park() has returned.

Requiring Pin<&mut Self> for set_error() also prevents callers from using
it through a shared Arc<JobQueue<T>>; moving err into JobQueueInner (or an
atomic) and avoiding &JobQueue<T> borrows in JobInternal and
DependencyWaker would resolve both issues.

[ ... ]

> +            // Job is submitted now. Signaling dependencies are now allo=
wed to
> +            // kick the worker.
> +            let _ =3D job.inner.nr_of_deps.fetch_sub(1, Relaxed);
> +
> +            inner.waiting_jobs.push_back(job.inner);
> +            drop(inner);
> +            jq.check_start_run_worker();

[Severity: Low]
Does calling check_start_run_worker() unconditionally here cause spurious
kworker wakeups when the submitted job still has unsignaled dependencies
(fetch_sub returned > 1)?

Similarly, JobQueue::complete_jobs_up_to_seqno() checks seqno <
*jq.last_completed instead of <=3D and unconditionally schedules both worke=
rs
even when no jobs completed or drop_list is empty, and RunWorker::run()
retains fulfilled job.dependencies allocations and upstream Fence
references for the entire hardware execution duration.

[ ... ]

> +impl<T: JobQueueOps + Send + Sync> ScopedWorkItem for RunWorker<'_, '_, =
T> {
> +    fn run(work: &ScopedWork<Self>) {
> +        // Synchronize against revocation in `JobQueue::drop`.
> +        let _lock_guard =3D work.srcu.read_lock();
> +        if work.parked.load(Relaxed) {
> +            return;
> +        }
> +
> +        let mut jq =3D work.inner.lock();
> +
> +        while let Some(job) =3D jq.waiting_jobs.pop_front() {

[Severity: Medium]
Should work.parked be re-checked on each iteration of the waiting_jobs
loop?

Because work.srcu.read_lock() is held across the entire loop and
work.parked is only checked once before entering it, calling
JobQueue::park() or dropping the JobQueue while T::run_job() is running
will stall synchronize_srcu() until every remaining ready job in
waiting_jobs has been dispatched to the driver.

[ ... ]

> +            let new_capacity =3D jq.capacity as i64 - i64::from(job.cost=
);
> +            if new_capacity < 0 {
> +                jq.waiting_jobs.push_front(job);
> +                break;
> +            }
> +            *jq.as_mut().project().capacity =3D new_capacity as u64;

[Severity: Medium]
Can casting jq.capacity (u64) to signed i64 permanently stall the queue or
panic on signed underflow when capacity_param exceeds i64::MAX (for
example, u64::MAX for an unbounded queue)?

Using jq.capacity.checked_sub(u64::from(job.cost)) handles the full u64
range without signed wraparound.

[ ... ]

> +            // run_job() above needs to be called without lock protectio=
n. Thus,
> +            // it is possible that the driver instructed completion righ=
t before
> +            // we could re-take the lock.
> +            if jq.last_completed >=3D seqno {
> +                *jq.as_mut().project().capacity +=3D u64::from(job.cost);
> +                fence.signal(Ok(()));
> +
> +                // Drop here directly if possible. Otherwise, let the Dr=
opWorker
> +                // take care of it.
> +                if core::mem::needs_drop::<T::JobDataType>() {
> +                    jq.drop_list.push_back(job);
> +                }
> +            } else {
> +                jq.running_jobs.push_back(job);
> +            }

[Severity: Medium]
As reported by Younes Akhouayri on v1 [1], can a job pushed to
jq.drop_list in this race branch sit unfreed indefinitely if
complete_jobs_up_to_seqno() already kicked DropWorker?

CPU0 (RunWorker::run)             CPU1 (IRQ / complete_jobs_up_to_seqno)
---------------------             --------------------------------------
drop(jq)
T::run_job(...)
                                  inner.lock()
                                  *jq.last_completed =3D seqno
                                  drop(jq_locked)
                                  check_start_drop_worker()
                                    (DropWorker sees empty drop_list)
jq =3D work.inner.lock()
if jq.last_completed >=3D seqno
  jq.drop_list.push_back(job)     <-- drop_worker never re-scheduled

Because RunWorker never schedules drop_worker, the completed job and any
GEM buffers or resources in T::JobDataType stay pinned in drop_list until a
later job completes or the JobQueue is dropped.

[ ... ]

> +impl<T: JobQueueOps + Send + Sync> ScopedWorkItem for DropWorker<'_, '_,=
 T> {
> +    fn run(work: &ScopedWork<Self>) {
> +        let mut jq_locked =3D work.inner.lock();
> +
> +        while let Some(job) =3D jq_locked.drop_list.pop_front() {
> +            drop(jq_locked);
> +            drop(job);
> +            jq_locked =3D work.inner.lock();
> +        }
> +    }
> +}

[Severity: High]
Can DropWorker::run() still hold a popped job (and its transmuted
&JobQueue<T>) after JobQueue::drop() returns and JobQueue's fields begin
dropping?

CPU0 (JobQueue::drop)             CPU1 (DropWorker::run)
---------------------             ----------------------
                                  work.inner.lock()
                                  job =3D drop_list.pop_front()
                                  drop(jq_locked)
                                  drop(job) -> synchronize_rcu()
self.park()  (syncs RunWorker only)
inner.lock()
take(drop_list)  (empty)
PinnedDrop::drop() returns
JobQueue fields start dropping    job still holds &JobQueue<T>  <-- dangling

DropWorker::run() releases work.inner.lock() and sleeps in drop(job)
without SRCU or park synchronization.  JobQueue::drop() only synchronizes
against RunWorker and drains inner.drop_list, violating Job::submit()'s
safety invariant and allowing a delayed DependencyWaker::on_signal() to
dereference self.jq on a partially destructed JobQueue.

[ ... ]

> +#[pin_data(PinnedDrop)]
> +pub struct JobQueue<T: JobQueueOps + Send + Sync> {

[Severity: High]
Can safe Rust code trigger a use-after-free in RunWorker or DropWorker
because neither T nor JobQueueOps::JobDataType is bounded by 'static?

JobQueue::new() is safe and initializes run_worker and drop_worker with
unsafe new_scoped_work! under the assumption that a pinned JobQueue cannot
be leaked.  If safe code leaks a Pin<KBox<JobQueue<T>>> with
core::mem::forget() after submitting a job, borrowed stack or heap data
referenced by T or T::JobDataType can be freed while the background workers
are still running.  Bounding T: 'static and JobDataType: 'static (or making
JobQueue::new() unsafe) would close this soundness hole.

> +    /// The queue's maximum available capacity.
> +    max_capacity: u64,
> +    /// The work queue on which the JobQueue drops the user's payload da=
ta.
> +    drop_queue: OwnedQueue,
> +    #[pin]
> +    #[uses('_: invariant, 'parked: invariant, 'srcu: invariant)]
> +    /// A worker for dropping the queue's jobs.
> +    drop_worker: ScopedWork<DropWorker<'inner, 'fctx, T>>,
> +    /// The work queue on which the JobQueue runs jobs ([`JobQueueOps::r=
un_job`]).
> +    run_queue: OwnedQueue,
> +    #[pin]
> +    #[uses('_: invariant)]
> +    /// The worker submitting the queue's ready jobs.
> +    run_worker: ScopedWork<RunWorker<'inner, 'fctx, T>>,

[Severity: Low]
Are the pin-init #[uses(...)] annotations swapped between drop_worker and
run_worker?  DropWorker only borrows inner, while RunWorker borrows parked
and srcu, so placing 'parked and 'srcu on drop_worker bypasses pin-init's
drop-order check for run_worker if fields are later reordered.

[ ... ]

> +            srcu <- new_srcu!(),
> +            parked: AtomicFlag::new(false),
> +            max_capacity: capacity_param,
> +            err: ECANCELED,
> +            // The initial sequence number always starts at 1, since har=
dware is
> +            // initialized to 0. Also makes internal logic easier.
> +            fctx <- FenceContext::new(1, &driver_name, &timeline_name,
> +                                      DriverDataWrapper::new(data)),
> +            inner <- new_spinlock_irq!(try_pin_init!(JobQueueInner {
> +                capacity: capacity_param,
> +                last_completed: 0,
> +                waiting_jobs: UniqueList::new(),
> +                running_jobs: UniqueList::new(),
> +                drop_list: UniqueList::new(),
> +            })),
> +            run_queue: Queue::new_unbound().mem_reclaim().build(c"JobQue=
ueRunQueue")?,
> +            // SAFETY: The worker does not get leaked. It drops together=
 with JobQueue.
> +            run_worker <- unsafe { new_scoped_work!("JobQueueRunWorker",=
 Ok(RunWorker {
> +                srcu: Pin::get_ref(srcu),
> +                parked,
> +                inner: Pin::get_ref(inner),
> +                fctx: Pin::get_ref(fctx),
> +            })) },
> +            drop_queue: Queue::new_unbound().build(c"JobQueueDropQueue")=
?,

[Severity: Medium]
Will allocating two private unbound workqueues (including a WQ_MEM_RECLAIM
rescuer kthread) and a dynamic per-CPU Srcu per JobQueue scale on
firmware-scheduled GPUs with one JobQueue per user context?

With hundreds or thousands of user GPU contexts, this creates a rescuer
kthread and per-CPU srcu_data allocation for every context, unlike C
drm_sched_init() which accepts a shared driver workqueue.

[ ... ]

> +                let fence =3D job.fence.as_ref().expect("fence not prese=
nt");
> +                fence.signal(Ok(()));
> +
> +                if needs_drop {
> +                    jq.drop_list.push_back(job);
> +                }
> +                // Otherwise, job is dropped here directly. Its fence wo=
n't
> +                // perform an RCU grace period wait.

[Severity: High]
Can calling fence.signal() and dropping non-Drop jobs while holding inner's
SpinLockIrq cause an ABBA deadlock with dma_fence->lock or a same-CPU
recursive spinlock deadlock?

CPU0                              CPU1
----                              ----
lock(JobQueue::inner)
                                  lock(dma_fence->lock)
lock(dma_fence->lock)
                                  lock(JobQueue::inner)

 *** DEADLOCK ***

CPU0: complete_jobs_up_to_seqno() -> fence.signal()
CPU1: dma_fence_signal_locked() -> on_signal() -> Job::submit()

Both complete_jobs_up_to_seqno() and RunWorker::run() call fence.signal()
under inner.lock(), synchronously running external fence callbacks while
both locks are held.  When needs_drop is false, dropping job under
SpinLockIrq also runs dma_fence_remove_callback() and dma_fence_put() for
every dependency with interrupts disabled.  Detaching completed jobs into a
local list and releasing inner.lock() before signaling and dropping avoids
the deadlock and IRQ-off latency.

> +            }
> +
> +            // This enables the RunWorker to complete a job that is not =
yet
> +            // in 'running_jobs', in case of a race against the lock.
> +            *jq.last_completed =3D seqno;
> +            drop(jq_locked);
> +
> +            self.check_start_run_worker();
> +            if needs_drop {
> +                self.check_start_drop_worker();
> +            }

[Severity: Medium]
As reported by Younes Akhouayri on v1 [1], because check_start_drop_worker()
runs here before a racing RunWorker::run() reacquires inner.lock() and
appends the completed job to jq.drop_list, DropWorker can observe an empty
list and exit, leaving the raced job stranded in drop_list until another
job completes or the queue is torn down.

[ ... ]

> +            let drop_list =3D core::mem::take(&mut inner_locked.drop_lis=
t);
> +            let waiting_jobs =3D core::mem::take(&mut inner_locked.waiti=
ng_jobs);
> +            let mut running_jobs =3D core::mem::take(&mut inner_locked.r=
unning_jobs);
> +
> +            drop(inner_locked);
> +
> +            while let Some(job) =3D running_jobs.pop_front() {
> +                let fence =3D job.fence.as_ref().expect("fence not prese=
nt");
> +                fence.signal(Err(self.err));
> +            }
> +
> +            drop(drop_list);
> +            drop(waiting_jobs);
> +            drop(running_jobs);

[Severity: Medium]
Does JobQueue::drop() drop waiting_jobs without signaling their fences with
ECANCELED first, and force a separate synchronize_rcu() per running job?

Dropping unsignaled DriverFences in waiting_jobs triggers DriverFence::drop=
()
to log pr_err!("DriverFence drops unsignaled. Danger of memory corruption!")
and run an unconditional synchronize_rcu() per job.  In the running_jobs
loop, each job is popped and dropped immediately after fence.signal(), so
cond_synchronize_rcu() blocks for a full grace period on every iteration
before signaling the next fence.  Signaling all running_jobs and
waiting_jobs before dropping any of them avoids the error log flood and
coalesces the RCU waits into a single grace period.

[1] https://lore.kernel.org/r/kw-1794059738.215694434-299782-0@younes.io

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222101534.6206=
41-2-phasta@kernel.org?part=3D8
