# hyperbook

TODO
* remember last login
* sort out moderator pull down on Hyperbooks page (show blank if all moderators)
* Choosing a moderator should make the page refresh
* Store map coords in CONNECTED USERS tables but allow moderators to set default values in CHAPTERS
    * allow readers to reset their coords to moderator's values
* Make sure all pages work on different screen sizes
* Submit to Play and Apple stores
* Sort out editor - buttons missing at bottom of page 
* Investigate monetization
* Sort out visibility and permissions
* add tooltips to Chapter Read, Hyperbook Display, etc.
* New database fields:
*   createdDateTime, modifiedDateTime on chapters

ENHANCEMENTS

* <1> Allow users to add comments by creating new chapters & allow create new chapter
  when adding link in editor
* <5> Add return button in chapter read when arrive from other chapter (implies push
  and pop)
* Add like/dislike facility with publicly visible results
* Decide whether shapes and sizes of nodes should carry meaning
* Add notification system on hyperbook changes
* Add facility in Chapter Edit to insert standard icons in chapters
* Standardize icons
* Remove ConnectedUser collection
* Improve introduction

CONNECTEDUSER STATUS: Moderator, Reader, Writer (modify only own chapters, add chapters as comments),
Editor (modify all chapters)


1. Discussion Group: Moderator invites writers who can create, edit and delete own
   chspters, add link to new chapter as comment. Hyperbook hidden.
2. Collaborative Document: Moderator invites readers and writers who can create,
   edit all chapters. Hyperbook hidden.
3. Open Forum: Writers can request to be admitted; they can then create, edit and delete own
   chspters, add link to new chapter as comment.  Open to all readers. Hyperbook on public list.
4. Open Document: Open to all readers, only moderator creates content.  Hyperbook on public list.
5. Commentable Document: Open to all writers who can create, edit and delete chapters, but only as comments to
   existing chapters. Hyperbook on public list
6. Available Document: Readers can request to gain access. Hyperbook on public list.
7. Closed Document: Moderator invites readers. Hyperbook hidden.


