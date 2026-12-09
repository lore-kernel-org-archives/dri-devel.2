Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE5D606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 03:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V59qAfGW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E07C10F99A;
	Wed,  9 Dec 2026 03:40:48 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B413010F990
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 03:40:41 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-491846221ffso443930f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 19:40:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796787640; cv=none;
 d=google.com; s=arc-20260327;
 b=KwzQPxJb5dlRCgFHBzP625lUIJ7psbHeyFzyCVsehmQ3hp9ASQBaX6VFVLGxC1C23t
 sQg3R8bhINoiGFCO+NMSYLYmDhsJZKm7VYMCOioFEHRNi59DWvUuP8DRhmDgDpUM0XXZ
 nvI58KxAjW1ZnVyIosggFrVQ76OireN04DvpjcVDRz8RN+13JkP/dqO5xG3LlziYio43
 B775MrELC/tA9GFEp5GN8xO6JlNqMJpbbEPJDObwcbbHVKGzBJ0ZJHCS0JGAsKb2tx27
 enlGBMdy5+oKm4EvBKak/KU9G/AKdmihi9+c6RNX3qLfV+HWm/vglX7pkrrWu92YkFjk
 AgTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=l8j0zkV8CqX5UW1fjPd32AqZKFJmNo+XaiR33OQKiug=;
 fh=n9dU3i5kQPBG8KJS6aJC46h33B/C+3MB3reUNjDZq4I=;
 b=OqAPn2q4/PTruUUpFtvzvZOICtc1JNDSKpG2M0SyGtj/D1sTlEA9jbWt3w39vRTOBJ
 KP/XATLjO3RDBekdeGrybGEF+2hqUphhw5FpskYzKBsxjAhb9sD0cqOxXKnyKXLzh8KJ
 tMX1Mdo/rQv9wLCD8gZxXASrTLNkyOTYog6V6KngCWqZ9muXH3gM8MyXvvpc9/Fe87gE
 /rxuydaArJ2GaOg2vtY0YqQVN51RST+8CTF8fvTr98RY+EDVPKT+VntSLhaNTbWhGr1A
 rbvVpdQtLhfUs57u3gpdSNoLi2fIWJ67I/w9y+6PLWAMIqui2qNAAseJ+eQWTWYdm6M/
 /9WA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796787640; x=1797392440; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=l8j0zkV8CqX5UW1fjPd32AqZKFJmNo+XaiR33OQKiug=;
 b=V59qAfGW+z8LhCuu39Pabksh3zHP7k/F1Ju4kaVSYByxswBxv/WwDNB/uJcf1cf5II
 vyWQmtD6t1U2Ohm6oZMVKdQuzzqzwEbCciUuz6xd+S1gh7vyqm3i6a+RL7WAtkInxtFs
 CJB9gxUYX7/Z1mMXl0c5X99g+0Vuc7MYBoFKU088aMm51RlEVA4anKAsYh3vSArHkmb9
 E9yF9yhp0oo1vruB/gHFPweXm/Y7mJCMIzp5LPmU/nJFifTNHYuDhNPdvhgxNbAFBU4w
 itl/QJs2dzlQp9N2Z3fllUDBgZstpChr0akTYKvcYIOzhdOXMiwgv/xNEUwYFbm+lKb2
 LXTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796787640; x=1797392440;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=l8j0zkV8CqX5UW1fjPd32AqZKFJmNo+XaiR33OQKiug=;
 b=IvYjo9Zncx21mHGRt4sUJIHxUdXzO2eTFb0ud9WhXTagwTf/1Hk7C6BoOHds3gAXxj
 apgLIEmbgyvPsxVuoPDiwyEteKGohT9OiUE6RhHsqwEaDEYT0IFBJibDDH1k1V5V0OX9
 9+5qP13hiiSm6nw46awD+jDxacPaGGOslj1Kp8HD9WekDOLB4tGmojXKpXYZSzkR5X9+
 i4/L/9IMAH3+PFUJJ7n+NGSN0rGw5h2pgC6rh53PJc9zJVwQbzmy9wvx10tCTZt1sh+s
 e7t5jDPnw9xDhuPL7/sctwhXNiQ0q0sHcliE0lmTomqVRF9Wh7onsAmt8QfAS0xg/2eF
 Y7jA==
X-Gm-Message-State: AB4q+uEKloxG9uRd2s5NhWQ0oV4McSdpB/Cic7mbrhT6o7Nl4PrIKce4
 Q3x7/jvHmWM5kN92OqOHzMApTaytn6X+7Vpdvy1YmR71FYXfeprF1Ug3zFP8zNw89Kziu+XkCOo
 x7KLNRz09Rd5Wz06N9fTAGvMztHVnpyo=
X-Gm-Gg: AZFdTZdNxUr8sKmbnaVspKbFr8XDC6IrK6WCXXDvKiA8Ko8g9t2btKEC+TkNAyPbkCR
 uIZ3+V+JqFmnxaxI8Gg3jYN8yM3F/NoAdNC+yc+hUa838y0Z4+8GIrZfC+YkuvBl4/QURdC9KGR
 d4exwoI0gMvChrkWwVse68q41Vk1923bT+waOUnQ98cDavRCHnGqLXWW2USoSLmMvzuKFStcIsM
 +cwfwWm81FDMMAFQv4tPC49hpvX/pGSbAHDcpM39/ZmE6HPOStCzoh6pI8Q8SGzH026vzWcoUkL
 +MfH8jQbnLGt8vqfV+llU7r70qeoUV4X79n4cKBWZ1ZeiqzsyAsnFIgATDK/msrRIpO0fQJcbS2
 IiSxsTNHwh+Tmj0UcVfos+9J5Swv1h/ri00qoT33Lyk+0B1B9Nd7kpDFR0QkP9Fp9ViBoeSQ=
X-Received: by 2002:a05:6000:200f:b0:493:f3f2:2241 with SMTP id
 ffacd0b85a97d-4e04b781dcfmr2221540f8f.23.1796787639791; Tue, 08 Dec 2026
 19:40:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-emailbox-review-0008-v1-1-2c9eff3e39ca@gmail.com>
 <sashiko-outbox-254226@kernel.org>
In-Reply-To: <sashiko-outbox-254226@kernel.org>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Wed, 9 Dec 2026 11:40:27 +0800
X-Gm-Features: Aa3M54o_3wy7NS7mOSMpkzp_PVvMaChy71rwVTUPyXPKOecbCZOW6RGXm0eOIx4
Message-ID: <CAGdLfDeqZCi07HfaR1q-GR+AF5M66JNWKM_ni8QE5XnLJ5NmgQ@mail.gmail.com>
Subject: Re: [PATCH] drm/tyr: stop polling AS slots after a command timeout
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
Content-Type: multipart/alternative; boundary="00000000000001b82806622b3919"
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000001b82806622b3919
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org,
 ojeda@kernel.org,
 gary@garyguo.net
Subject: Re: [PATCH] drm/tyr: stop polling AS slots after a command timeout
In-Reply-To: <sashiko-outbox-254226@kernel.org>
References: <20261207-emailbox-review-0008-v1-1-2c9eff3e39ca@gmail.com> <
sashiko-outbox-254226@kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=3DUTF-8
Content-Transfer-Encoding: 7bit

Thanks for the review. I checked both paths and reproduced the issues
with host tests extracted from the AS methods, using mocked MMIO and
polling. v1 writes configuration and LOCKADDR registers before rejecting
a faulted slot, and keeps returning EIO after STATUS becomes idle.

The v2 draft checks readiness before the parameter writes. A timed-out
slot is re-read once: it returns EIO while active and clears the timeout
bit when idle. It also checks STATUS once more at the polling deadline
before recording a timeout.

All ten host regression tests pass with v2, and the Tyr object builds
with CLIPPY=3D1.

Best regards,
Shengqiang Zeng

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=887=E6=97=A5=E5=91=
=A8=E4=B8=80 22:19=E5=86=99=E9=81=93=EF=BC=9A

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/tyr: as_enable() and as_start_update() write MMIO regs on
>   faulted AS slots
> - [Medium] drm/tyr: as_wait_ready() latches as_fault without rechecking
>   STATUS
> --
>
> commit 146018fd41c5eb4783e8b9f376aaf7b66b39c92e
> Author: Shengqiang Zeng <poilandgginchi@gmail.com>
>
> drm/tyr: stop polling AS slots after a command timeout
>
> This commit records AS slots whose readiness poll times out in a new
> as_fault bitmask on AddressSpaceManager and returns EIO on subsequent
> waits for those slots.
>
> > diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs
> b/drivers/gpu/drm/tyr/mmu/address_space.rs
> > index 76e3d2df6afd4..9697298180126 100644
> > --- a/drivers/gpu/drm/tyr/mmu/address_space.rs
> > +++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
>
> [ ... ]
>
> > @@ -215,16 +219,28 @@ fn validate_as_slot(&self, as_nr: usize) -> Resul=
t
> {
> >      /// Waits for an AS slot to become ready (not active).
> >      ///
> >      /// Returns an error if polling times out after 10ms or if registe=
r
> access fails.
> > -    fn as_wait_ready(&self, as_nr: usize) -> Result {
> > +    /// After a timeout, further waits on this slot return [`EIO`].
> > +    fn as_wait_ready(&mut self, as_nr: usize) -> Result {
> > +        self.validate_as_slot(as_nr)?;
> > +        if self.as_fault & (1 << as_nr) !=3D 0 {
> > +            return Err(EIO);
> > +        }
>
> [Severity: Medium]
> Does checking as_fault only in as_wait_ready() leave MMIO parameter
> writes unguarded in as_enable() and as_start_update()?
>
> as_enable() writes TRANSTAB, TRANSCFG, and MEMATTR, and as_start_update()
> writes LOCKADDR before calling as_send_cmd_and_wait().  After a timeout
> in Vm::kill() -> deactivate(), the seat stays active and unmap_range()
> overwrites LOCKADDR on the faulted slot before failing with EIO.
>
> Mutating parameter registers on a slot whose prior command left
> STATUS.active_ext() set can corrupt an in-flight slow command.  Checking
> as_fault in as_enable() and as_start_update() before writing those
> registers would avoid modifying MMIO state on a faulted slot.
>
> >          let io =3D &*self.iomem;
> >          let op =3D || {
> >              let status_reg =3D STATUS::try_at(as_nr).ok_or(EINVAL)?;
> >              Ok(io.read(status_reg))
> >          };
> >          let cond =3D |status: &STATUS| -> bool { !status.active_ext() =
};
> > -        poll::read_poll_timeout(op, cond, Delta::from_micros(50),
> Delta::from_millis(10))?;
> > +        let result =3D
> > +            poll::read_poll_timeout(op, cond, Delta::from_micros(50),
> Delta::from_millis(10));
> >
> > -        Ok(())
> > +        if matches!(result, Err(ETIMEDOUT)) {
> > +            self.as_fault |=3D 1 << as_nr;
> > +            dev_err!(self.dev, "AS {} command timed out", as_nr);
> > +        }
> > +
> > +        result.map(|_| ())
>
> [Severity: Medium]
> Can a single transient 10 ms timeout permanently disable a healthy AS
> slot here?
>
> as_wait_ready() runs in preemptible context with a 10 ms timeout
> (panthor uses 100 ms), and poll::read_poll_timeout() does not re-read
> STATUS after a timeout check.  Preemption over 10 ms or a slow flush can
> latch as_fault even after hardware clears active_ext().
>
> Because later waits return EIO without reading STATUS again,
> Firmware::drop() -> Vm::kill() -> deactivate() cannot run as_disable(),
> SlotManager::evict_slot() keeps the seat active and pins Arc<VmAsData>,
> and subsequent unmap_range() calls fail with EIO.
>
> Performing a single non-blocking STATUS read when as_fault is set,
> returning EIO if active_ext() is still true or clearing the fault bit
> otherwise, would avoid repeated 10 ms waits on stuck slots without
> permanently disabling recovered ones.
>
> --
> Sashiko AI review =C2=B7
> https://sashiko.dev/#/patchset/20261207-emailbox-review-0008-v1-1-2c9eff3=
e39ca@gmail.com?part=3D1
>

--00000000000001b82806622b3919
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">From: Shengqiang Zeng &lt;<a href=3D"mailto:poilandgginchi=
@gmail.com">poilandgginchi@gmail.com</a>&gt;<br>To: <a href=3D"mailto:sashi=
ko-reviews@lists.linux.dev">sashiko-reviews@lists.linux.dev</a><br>Cc: <a h=
ref=3D"mailto:dri-devel@lists.freedesktop.org">dri-devel@lists.freedesktop.=
org</a>,<br>=C2=A0<a href=3D"mailto:ojeda@kernel.org">ojeda@kernel.org</a>,=
<br>=C2=A0<a href=3D"mailto:gary@garyguo.net">gary@garyguo.net</a><br>Subje=
ct: Re: [PATCH] drm/tyr: stop polling AS slots after a command timeout<br>I=
n-Reply-To: &lt;<a href=3D"mailto:sashiko-outbox-254226@kernel.org">sashiko=
-outbox-254226@kernel.org</a>&gt;<br>References: &lt;<a href=3D"mailto:2026=
1207-emailbox-review-0008-v1-1-2c9eff3e39ca@gmail.com">20261207-emailbox-re=
view-0008-v1-1-2c9eff3e39ca@gmail.com</a>&gt; &lt;<a href=3D"mailto:sashiko=
-outbox-254226@kernel.org">sashiko-outbox-254226@kernel.org</a>&gt;<br>MIME=
-Version: 1.0<br>Content-Type: text/plain; charset=3DUTF-8<br>Content-Trans=
fer-Encoding: 7bit<br><br>Thanks for the review. I checked both paths and r=
eproduced the issues<br>with host tests extracted from the AS methods, usin=
g mocked MMIO and<br>polling. v1 writes configuration and LOCKADDR register=
s before rejecting<br>a faulted slot, and keeps returning EIO after STATUS =
becomes idle.<br><br>The v2 draft checks readiness before the parameter wri=
tes. A timed-out<br>slot is re-read once: it returns EIO while active and c=
lears the timeout<br>bit when idle. It also checks STATUS once more at the =
polling deadline<br>before recording a timeout.<br><br>All ten host regress=
ion tests pass with v2, and the Tyr object builds<br>with CLIPPY=3D1.<br><b=
r>Best regards,<br>Shengqiang Zeng<br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">&lt;<a href=3D"=
mailto:sashiko-bot@kernel.org">sashiko-bot@kernel.org</a>&gt; =E4=BA=8E2026=
=E5=B9=B412=E6=9C=887=E6=97=A5=E5=91=A8=E4=B8=80 22:19=E5=86=99=E9=81=93=EF=
=BC=9A<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0=
px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Thank you=
 for your contribution! Sashiko AI review found 2 potential<br>
issues to consider:<br>
- [Medium] drm/tyr: as_enable() and as_start_update() write MMIO regs on<br=
>
=C2=A0 faulted AS slots<br>
- [Medium] drm/tyr: as_wait_ready() latches as_fault without rechecking<br>
=C2=A0 STATUS<br>
--<br>
<br>
commit 146018fd41c5eb4783e8b9f376aaf7b66b39c92e<br>
Author: Shengqiang Zeng &lt;<a href=3D"mailto:poilandgginchi@gmail.com" tar=
get=3D"_blank">poilandgginchi@gmail.com</a>&gt;<br>
<br>
drm/tyr: stop polling AS slots after a command timeout<br>
<br>
This commit records AS slots whose readiness poll times out in a new<br>
as_fault bitmask on AddressSpaceManager and returns EIO on subsequent<br>
waits for those slots.<br>
<br>
&gt; diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/dr=
m/tyr/mmu/address_space.rs<br>
&gt; index 76e3d2df6afd4..9697298180126 100644<br>
&gt; --- a/drivers/gpu/drm/tyr/mmu/address_space.rs<br>
&gt; +++ b/drivers/gpu/drm/tyr/mmu/address_space.rs<br>
<br>
[ ... ]<br>
<br>
&gt; @@ -215,16 +219,28 @@ fn validate_as_slot(&amp;self, as_nr: usize) -&g=
t; Result {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 /// Waits for an AS slot to become ready (not acti=
ve).<br>
&gt;=C2=A0 =C2=A0 =C2=A0 ///<br>
&gt;=C2=A0 =C2=A0 =C2=A0 /// Returns an error if polling times out after 10=
ms or if register access fails.<br>
&gt; -=C2=A0 =C2=A0 fn as_wait_ready(&amp;self, as_nr: usize) -&gt; Result =
{<br>
&gt; +=C2=A0 =C2=A0 /// After a timeout, further waits on this slot return =
[`EIO`].<br>
&gt; +=C2=A0 =C2=A0 fn as_wait_ready(&amp;mut self, as_nr: usize) -&gt; Res=
ult {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.validate_as_slot(as_nr)?;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 if self.as_fault &amp; (1 &lt;&lt; as_nr)=
 !=3D 0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return Err(EIO);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
[Severity: Medium]<br>
Does checking as_fault only in as_wait_ready() leave MMIO parameter<br>
writes unguarded in as_enable() and as_start_update()?<br>
<br>
as_enable() writes TRANSTAB, TRANSCFG, and MEMATTR, and as_start_update()<b=
r>
writes LOCKADDR before calling as_send_cmd_and_wait().=C2=A0 After a timeou=
t<br>
in Vm::kill() -&gt; deactivate(), the seat stays active and unmap_range()<b=
r>
overwrites LOCKADDR on the faulted slot before failing with EIO.<br>
<br>
Mutating parameter registers on a slot whose prior command left<br>
STATUS.active_ext() set can corrupt an in-flight slow command.=C2=A0 Checki=
ng<br>
as_fault in as_enable() and as_start_update() before writing those<br>
registers would avoid modifying MMIO state on a faulted slot.<br>
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 let io =3D &amp;*self.iomem;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 let op =3D || {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 let status_reg =3D STA=
TUS::try_at(as_nr).ok_or(EINVAL)?;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Ok(io.read(status_reg)=
)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 };<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 let cond =3D |status: &amp;STATUS| -=
&gt; bool { !status.active_ext() };<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 poll::read_poll_timeout(op, cond, Delta::=
from_micros(50), Delta::from_millis(10))?;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 let result =3D<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 poll::read_poll_timeout(op,=
 cond, Delta::from_micros(50), Delta::from_millis(10));<br>
&gt;=C2=A0 <br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 Ok(())<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 if matches!(result, Err(ETIMEDOUT)) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 self.as_fault |=3D 1 &lt;&l=
t; as_nr;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev_err!(<a href=3D"http://=
self.dev" rel=3D"noreferrer" target=3D"_blank">self.dev</a>, &quot;AS {} co=
mmand timed out&quot;, as_nr);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 result.map(|_| ())<br>
<br>
[Severity: Medium]<br>
Can a single transient 10 ms timeout permanently disable a healthy AS<br>
slot here?<br>
<br>
as_wait_ready() runs in preemptible context with a 10 ms timeout<br>
(panthor uses 100 ms), and poll::read_poll_timeout() does not re-read<br>
STATUS after a timeout check.=C2=A0 Preemption over 10 ms or a slow flush c=
an<br>
latch as_fault even after hardware clears active_ext().<br>
<br>
Because later waits return EIO without reading STATUS again,<br>
Firmware::drop() -&gt; Vm::kill() -&gt; deactivate() cannot run as_disable(=
),<br>
SlotManager::evict_slot() keeps the seat active and pins Arc&lt;VmAsData&gt=
;,<br>
and subsequent unmap_range() calls fail with EIO.<br>
<br>
Performing a single non-blocking STATUS read when as_fault is set,<br>
returning EIO if active_ext() is still true or clearing the fault bit<br>
otherwise, would avoid repeated 10 ms waits on stuck slots without<br>
permanently disabling recovered ones.<br>
<br>
-- <br>
Sashiko AI review =C2=B7 <a href=3D"https://sashiko.dev/#/patchset/20261207=
-emailbox-review-0008-v1-1-2c9eff3e39ca@gmail.com?part=3D1" rel=3D"noreferr=
er" target=3D"_blank">https://sashiko.dev/#/patchset/20261207-emailbox-revi=
ew-0008-v1-1-2c9eff3e39ca@gmail.com?part=3D1</a><br>
</blockquote></div>

--00000000000001b82806622b3919--
